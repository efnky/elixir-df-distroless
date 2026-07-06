defmodule App.MixProject do
  use Mix.Project

  def project do
    [
      app: :app,
      version: "0.1.0",
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      releases: releases()
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {App.Application, []}
    ]
  end

  defp deps do
    [
      {:plug_cowboy, "~> 2.7"}
    ]
  end

  defp releases do
    [
      app: [include_executables_for: [:unix]]
    ]
  end
end
