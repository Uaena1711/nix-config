# Large or occasional tools.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    imagemagick
    ocrmypdf
    ollama
    pandoc
    poppler-utils
    prowler
    tesseract
    whisper-cpp
  ];
}
