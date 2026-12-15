class BadAppleHalfblocks < Formula
  desc "2000x1500 Subpixel Unicode Half-Block Bad Apple!! Studio"
  homepage "https://github.com"
  url "https://github.com/Kilian-star/bad-apple-halfblocks/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "3a584e838c9c601c16e8022c25e314faf681f8862038513663ab5af34e626cb4"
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
