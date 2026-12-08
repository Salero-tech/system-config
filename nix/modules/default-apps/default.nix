{ ... }:
{
  flake.modules.homeManager.default-apps = { config, pkgs, ... }:

  let
    browser = "app.zen_browser.zen.desktop";
    textEditor = "org.gnome.TextEditor.desktop";
    imageViewer = "org.gnome.eog.desktop";
    videoPlayer = "org.gnome.Showtime.desktop";
    audioPlayer = "org.gnome.Decibels.desktop";
    pdfViewer = "org.gnome.Papers.desktop";
    writer = "libreoffice-writer.desktop";
    calc = "libreoffice-calc.desktop";
    impress = "libreoffice-impress.desktop";
    draw = "libreoffice-draw.desktop";
    modelViewer = "io.github.nokse22.Exhibit.desktop";
    nautilus = "org.gnome.Nautilus.desktop";
  in
  {

    xdg.userDirs = {
      enable = true;
      createDirectories = false;
    };

    xdg.mimeApps =  {
      enable = true;
      defaultApplications = {
        "x-scheme-handler/http" = browser;
        "x-scheme-handler/https" = browser;
        "text/html" = browser;

        "text/plain" = textEditor;
        "application/x-zerosize" = textEditor;

        "image/jpeg" = imageViewer;
        "image/png" = imageViewer;
        "image/gif" = imageViewer;
        "image/webp" = imageViewer;
        "image/tiff" = imageViewer;
        "image/bmp" = imageViewer;
        "image/svg+xml" = imageViewer;

        "video/mp4" = videoPlayer;
        "video/x-matroska" = videoPlayer;
        "video/webm" = videoPlayer;
        "video/quicktime" = videoPlayer;

        "audio/mpeg" = audioPlayer;
        "audio/ogg" = audioPlayer;
        "audio/wav" = audioPlayer;
        "audio/x-wav" = audioPlayer;
        "audio/mp4" = audioPlayer;
        "audio/flac" = audioPlayer;

        "application/pdf" = pdfViewer;

        "model/stl" = modelViewer;
        "model/obj" = modelViewer;
        "model/gltf+json" = modelViewer;
        "model/gltf-binary" = modelViewer;
        "model/3mf" = modelViewer;

        "application/vnd.oasis.opendocument.text" = writer;
        "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = writer;
        "application/msword" = writer;

        "application/vnd.oasis.opendocument.spreadsheet" = calc;
        "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" = calc;
        "application/vnd.ms-excel" = calc;

        "application/vnd.oasis.opendocument.presentation" = impress;
        "application/vnd.openxmlformats-officedocument.presentationml.presentation" = impress;
        "application/vnd.ms-powerpoint" = impress;

        "application/vnd.oasis.opendocument.graphics" = draw;

        "application/x-tar" = nautilus;
        "application/x-bzip2" = nautilus;
        "application/x-7z-compressed" = nautilus;
        "application/x-rar" = nautilus;
        "application/x-xz" = nautilus;
        "application/x-compressed-tar" = nautilus;
        "application/x-bzip" = nautilus;
        "x-scheme-handler/kdeconnect" = nautilus;
        "inode/directory" = nautilus;
      };
    };
  };
}