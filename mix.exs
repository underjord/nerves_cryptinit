defmodule NervesCryptinit.MixProject do
  use Mix.Project

  @source_url "https://github.com/underjord/nerves_cryptinit"

  # src/Makefile holds the version and builds it into the init binary.
  @version ~r/^VERSION = (\S+)$/m
           |> Regex.run(File.read!(Path.join(__DIR__, "src/Makefile")), capture: :all_but_first)
           |> hd()

  def project do
    [
      app: :nerves_cryptinit,
      version: @version,
      elixir: "~> 1.16",
      description:
        "A tiny Linux initramfs init that verifies the rootfs with dm-verity, " <>
          "optionally decrypting it with dm-crypt first. Ships as C source.",
      package: package(),
      source_url: @source_url,
      deps: deps(),
      name: "nerves_cryptinit",
      docs: docs(),
      aliases: aliases()
    ]
  end

  def docs do
    [
      main: "readme",
      extras: ["README.md"]
    ]
  end

  # No dialyzer: there's no Elixir code for it to analyze.
  def aliases do
    [
      check: [
        "hex.audit",
        "compile --warnings-as-errors --force",
        "format --check-formatted",
        "credo --strict",
        "deps.unlock --check-unused",
        "spellweaver.check"
      ],
      precommit: [
        "hex.audit",
        "compile --warnings-as-errors --force",
        "format",
        "credo --strict",
        "deps.unlock --unused",
        "spellweaver.check",
        "test"
      ]
    ]
  end

  def cli do
    [
      preferred_envs: [precommit: :test]
    ]
  end

  defp deps do
    [
      {:nstandard, "~> 0.5", runtime: false},
      {:ex_doc, "~> 0.40", only: [:dev, :test], runtime: false},
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:spellweaver, "~> 0.1.8", only: [:dev, :test], runtime: false}
    ]
  end

  defp package do
    [
      files: ~w(src Makefile mix.exs README.md CHANGELOG.md LICENSE LICENSES REUSE.toml),
      licenses: ["Apache-2.0"],
      links: %{"GitHub" => @source_url},
      name: :nerves_cryptinit
    ]
  end
end
