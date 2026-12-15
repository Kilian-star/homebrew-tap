class BadAppleHalfblocks < Formula
  desc "8000x6000 Subpixel 8-Core Unicode Half-Block Bad Apple!! Studio"
  homepage "https://github.com"
  url "https://github.com/Kilian-star/bad-apple-halfblocks/archive/refs/tags/v1.0.8.tar.gz"
  sha256 "599728c18787e40cb2000cc41e2d6b8d858d20f0021556f141f76887d31027dc"
  license "MIT"

  depends_on "uv"

  def install
    libexec.install "bad_apple_halfblocks.py"
    (bin/"bad-apple-halfblocks").write <<~EOS
      #!/usr/bin/env bash
      exec "#{Formula["uv"].opt_bin}/uv" run "#{libexec}/bad_apple_halfblocks.py" "$@"
    EOS
  end
end
