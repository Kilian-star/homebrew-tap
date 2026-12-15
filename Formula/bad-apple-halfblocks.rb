class BadAppleHalfblocks < Formula
  desc "8000x6000 Subpixel 8-Core Unicode Half-Block Bad Apple!! Studio"
  homepage "https://github.com"
  url "https://github.com/Kilian-star/bad-apple-halfblocks/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "54482969f1411db2656096ce2f26551b1b605abab1450a2023ebd76cd209f846"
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
