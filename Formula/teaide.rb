class Teaide < Formula
  desc "IDE where people review and agents write"
  homepage "https://teaide.dev/"
  version "0.1.15"
  license "FSL-1.1-ALv2"

  if Hardware::CPU.arm?
    url "https://teaide.dev/download/0.1.15/teaide-0.1.15-linux-arm64.tar.gz"
    sha256 "18058c434ba2a56f61db39b3c5c0dd171a16230bf62b994fa009bff9043a5993"
  else
    url "https://teaide.dev/download/0.1.15/teaide-0.1.15-linux-amd64.tar.gz"
    sha256 "95e46d5340bb779db35dfa88c7f35579cec650ff35952c355043852845590514"
  end

  livecheck do
    url "https://teaide.dev/download/latest/SHA256SUMS"
    regex(/teaide[._-]v?(\d+(?:\.\d+)+)-linux-/i)
  end

  depends_on :linux

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/teaide"
    (share/"applications").install libexec/"share/applications/teaide.desktop"
    (share/"icons/hicolor/scalable/apps").install libexec/"share/icons/hicolor/scalable/apps/teaide.svg"
    inreplace share/"applications/teaide.desktop", /^Exec=.*/, "Exec=#{opt_bin}/teaide"
  end

  def caveats
    <<~EOS
      TeaIDE needs glibc 2.35 or later (Ubuntu 22.04, Debian 12, Fedora 36, current Arch).
      Run teaide; it opens its page in Chrome's or Chromium's app window when one is installed.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teaide version")
  end
end
