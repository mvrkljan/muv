defmodule MudverseWeb.Router do
  use MudverseWeb, :router

  pipeline :browser do
    plug(:accepts, ["html"])
    plug(:fetch_session)
    plug(:fetch_flash)
    plug(:protect_from_forgery)
    plug(:put_secure_browser_headers)
  end

  pipeline :api do
    plug(:accepts, ["json-api"])
    plug Triplex.ParamPlug, param: :tenant
    #plug Triplex.SubdomainPlug, endpoint: MudverseWeb.Endpoint
    plug Triplex.EnsurePlug
  end

  scope "/", MudverseWeb do
    # Use the default browser stack
    pipe_through(:browser)

    get("/", PageController, :index)
  end

  scope "/api/admin", MudverseWeb.Admin.API, as: :admin do
    pipe_through(:api)

    resources "/conditionables", ConditionableController, except: [:new, :edit]
    resources "/condition-sets", ConditionSetController, except: [:new, :edit]
    resources "/condition-state", ConditionStateController, except: [:new, :edit]
    resources "/describables", DescribableController, except: [:new, :edit]
    resources "/descriptions", DescriptionController, except: [:new, :edit]
    resources "/exits", ExitController, except: [:new, :edit]
    resources "/featurables", FeaturableController, except: [:new, :edit]
    resources "/features", FeatureController, except: [:new, :edit]
    resources "/names", NameController, except: [:new, :edit]
    resources "/nameables", NameableController, except: [:new, :edit]
    resources "/rooms", RoomController, except: [:new, :edit]
    resources "/stateables", StateableController, except: [:new, :edit]
    resources "/states", StateController, except: [:new, :edit]
  end

  # Other scopes may use custom stacks.
  # scope "/api", MudverseWeb do
  #   pipe_through :api
  # end
end
