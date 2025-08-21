//
//  FaceDetetingCameraView.swift
//  MagicApp
//
//  Created by Jonathan Casillas on 20/08/25.
//

import SwiftUI
import AVFoundation
import Vision

struct FaceDetetingCameraView: View {
    @StateObject var viewModel = FaceDetectionViewModel()
        
        var body: some View {
            GeometryReader { geo in
                
                let width = geo.size.width * 0.8
                let height = geo.size.height * 0.6
                let ovalRect = CGRect(
                        x: (geo.size.width - width)/2,
                        y: (geo.size.height - height)/2,
                        width: width,
                        height: height
                )
                
                CameraView(viewModel: viewModel)
                    .ignoresSafeArea()
                
                Ellipse()
                        .stroke(Color.green, lineWidth: 4)
                        .frame(width: width, height: height)
                        .position(x: geo.size.width/2, y: geo.size.height/2)
                        .onAppear {
                            viewModel.ellipseRect = ovalRect
                        }

                
                // ✅ Contador grande en medio de la pantalla
                if let count = viewModel.countdown {
                    Text("\(count)")
                        .font(.system(size: 100, weight: .bold))
                        .foregroundColor(.white)
                        .shadow(radius: 10)
                }
                
                VStack {
                    if viewModel.faceDetected {
                        Text("😊 Rostro detectado")
                            .padding()
                            .background(Color.green.opacity(0.7))
                            .cornerRadius(12)
                    } else {
                        Text("❌ Ningún rostro")
                            .padding()
                            .background(Color.red.opacity(0.7))
                            .cornerRadius(12)
                    }
                    Spacer()
                }
                .padding()
                
                if let image = viewModel.capturedImage {
                    VStack {
                        Spacer()
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 200)
                            .padding()
                            .background(Color.black.opacity(0.7))
                            .cornerRadius(12)
                    }
                }
            }
        }		
}

class FaceDetectionViewModel: NSObject, ObservableObject,
                              AVCaptureVideoDataOutputSampleBufferDelegate,
                              AVCapturePhotoCaptureDelegate {
    @Published var faceDetected: Bool = false
    @Published var capturedImage: UIImage? = nil
    @Published var countdown: Int? = nil   // 👈 contador visible
    @Published var ellipseRect: CGRect = .zero
    
    private var session: AVCaptureSession?
    private var photoOutput = AVCapturePhotoOutput()
    private var timer: Timer?
    private var isCountingDown = false
    
    func startSession(previewLayer: AVCaptureVideoPreviewLayer) {
        let session = AVCaptureSession()
        session.sessionPreset = .photo
        
        guard let device = AVCaptureDevice.default(.builtInWideAngleCamera,
                                                   for: .video,
                                                   position: .front),
              let input = try? AVCaptureDeviceInput(device: device) else { return }
        
        if session.canAddInput(input) { session.addInput(input) }
        
        let output = AVCaptureVideoDataOutput()
        output.setSampleBufferDelegate(self, queue: DispatchQueue(label: "videoQueue"))
        if session.canAddOutput(output) { session.addOutput(output) }
        
        if session.canAddOutput(photoOutput) { session.addOutput(photoOutput) }
        
        previewLayer.session = session
        previewLayer.videoGravity = .resizeAspectFill
        
        self.session = session
        session.startRunning()
    }
    
    // MARK: - Detección de rostro
    func captureOutput(_ output: AVCaptureOutput,
                       didOutput sampleBuffer: CMSampleBuffer,
                       from connection: AVCaptureConnection) {
        guard let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }
        let request = VNDetectFaceRectanglesRequest { request, error in
            DispatchQueue.main.async {
                if let results = request.results as? [VNFaceObservation], !results.isEmpty {
                    self.faceDetected = true
                    if !self.isCountingDown {
                        self.startCountdown()
                    }
                } else {
                    self.faceDetected = false
                    self.timer?.invalidate()
                    self.isCountingDown = false
                    self.countdown = nil
                }
            }
        }
        let handler = VNImageRequestHandler(cvPixelBuffer: pixelBuffer, orientation: .up)
        try? handler.perform([request])
    }
    
    // MARK: - Contador 3..2..1
    private func startCountdown() {
        isCountingDown = true
        countdown = 3
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { t in
            if let current = self.countdown, current > 1 {
                self.countdown = current - 1
            } else {
                t.invalidate()
                self.countdown = nil
                self.takePhoto()
                self.isCountingDown = false
            }
        }
    }
    
    func takePhoto() {
        let settings = AVCapturePhotoSettings()
        photoOutput.capturePhoto(with: settings, delegate: self)
    }
    
    // MARK: - Foto capturada
    func photoOutput(_ output: AVCapturePhotoOutput,
                     didFinishProcessingPhoto photo: AVCapturePhoto,
                     error: Error?) {
        if let data = photo.fileDataRepresentation(),
           let image = UIImage(data: data) {
            DispatchQueue.main.async {
                self.capturedImage = image
            }
        }
    }
}




// MARK: - Vista de Preview
class PreviewView: UIView {
    override class var layerClass: AnyClass {
        return AVCaptureVideoPreviewLayer.self
    }
    var videoPreviewLayer: AVCaptureVideoPreviewLayer {
        return layer as! AVCaptureVideoPreviewLayer
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        videoPreviewLayer.frame = bounds
    }
}

// MARK: - SwiftUI CameraView
struct CameraView: UIViewRepresentable {
    @ObservedObject var viewModel: FaceDetectionViewModel
    
    func makeUIView(context: Context) -> PreviewView {
        let view = PreviewView()
        viewModel.startSession(previewLayer: view.videoPreviewLayer)
        return view
    }
    
    func updateUIView(_ uiView: PreviewView, context: Context) {}
}

#Preview {
    FaceDetetingCameraView()
}
