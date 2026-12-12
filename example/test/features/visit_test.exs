defmodule ExampleWeb.Features.VisitTest do
  use ExampleWeb.FeatureCase, async: false

  setup do
    config = PhoenixReplay.Config.load()
    PhoenixReplay.Catalog.clear(config)
    on_exit(fn -> PhoenixReplay.Catalog.clear(config) end)
    :ok
  end

  test "a visit through two LiveViews is one row of the dashboard, with both pages", %{
    session: session
  } do
    visit = by_css("li[id^='visit-']")

    session
    |> visit("/?utm_source=newsletter&utm_medium=email&utm_campaign=launch")
    |> click(button("Active"))
    # The search page has no interaction of its own; the visit keeps it.
    |> visit("/search")
    |> visit("/replay")
    |> assert(count(visit, 1))
    |> assert_has(filter(visit, has_text: "/ → /search"))
    |> assert_has(filter(visit, has_text: "newsletter"))
  end
end
