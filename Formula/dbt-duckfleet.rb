class DbtDuckfleet < Formula
  desc "dbt-core v2 with DuckFleet as a built-in adapter"
  homepage "https://github.com/athvin/dbt"
  version "0.1.13"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.13/dbt-darwin-aarch64.tar.gz"
      sha256 "f558225aa2d64762288cf689c5053986d831a8880bc6e208f776cc4175de6bfb"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.13/dbt-darwin-x86_64.tar.gz"
      sha256 "b6414c52379731311d5a18cb5a90e687f3b9940ce34b6496358e1f91de3c8c4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.13/dbt-linux-aarch64.tar.gz"
      sha256 "df192704939cece3d13b746cc9231be0bb1b64eab7531a7537d16aecea0c86f8"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.13/dbt-linux-x86_64.tar.gz"
      sha256 "6a3af06be2d2c0c059df97119c5aff284d06db1695b14c90776b1b4e843e88b9"
    end
  end

  # Installs a `dbt` command: unlink any other dbt (pip, pipx) on PATH first.
  def install
    bin.install "dbt"
  end

  test do
    assert_match "dbt", shell_output("#{bin}/dbt --version")
  end
end
