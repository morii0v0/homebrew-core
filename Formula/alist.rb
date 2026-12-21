# frozen_string_literal: true

# Alist is a hombrew Formula class which installs the Alist language server.
class Alist < Formula
  desc "Alist - An unofficial, unendorsed language server for alist written in C++"
  homepage "https://github.com/AlistGo/alist"
  license "AGPL-3.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  url "https://github.com/AlistGo/alist/releases/download/v3.70.0/alist-darwin-arm64.tar.gz"
  sha256 "a3f4a68d29c9623c51bc22725f60c37800c01e343260c99de64c33d25ccf4303"

  on_intel do
    url "https://github.com/AlistGo/alist/releases/download/v3.60.0/alist-darwin-amd64.tar.gz"
    sha256 "aae0928d10d9c284d6975d31984da32ac7e40d4eae9a88928843a508d585bbcb"
  end

  def install
    prefix.install "alist"
  end

  test do
    system "#{bin}/alist", "--help"
  end
end
