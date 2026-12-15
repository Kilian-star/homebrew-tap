class BadAppleHalfblocks < Formula
  desc "8000x6000 Subpixel 8-Core Unicode Half-Block Bad Apple!! Studio"
  homepage "https://github.com"
  url "https://github.com/Kilian-star/bad-apple-halfblocks/archive/refs/tags/v1.0.4.tar.gz"
  sha256 "3512325a64b7caf5c7085c637bbc3b31e9270d8b831ee1007d6a847d5a0d0893"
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
