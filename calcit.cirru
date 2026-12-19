
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |reel.calcit/ |alerts.calcit/
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (reel on-control on-op)
            let
                store $ :store reel
                states $ :states store
                prompt-plugin $ use-prompt-with (>> states :prompt)
                  {} (:text "|Add Swagger JSON here") (:multiline? true)
                    :input-style $ {} (:height |50vh) (:font-family ui/font-code)
                    :card-style $ {} $ :max-width |60vw
                  , prompt-state-op
                focus $ :focus store
                api-data $ :api-data store
              div
                {} $ :style $ .merge ui/global ui/fullscreen ui/row
                div
                  {} $ :style $ .merge ui/expand ui/column
                    {} $ :padding "|20px 20px"
                  div ({})
                    match api-data
                      (:some data)
                        comp-json-block data ([]) focus
                      (:none) (<> "|Load a Swagger schema to begin.")
                  space-y 200
                div
                  {} $ :style $ {} (:padding "|4px 8px")
                  div ({})
                    button $ {} (:style ui/button) (:inner-text |Load)
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn *dispatch-op $ -> Unit
                          -> Unit
                        ; println $ :content state
                        .show prompt-plugin d! $ fn (text)
                          fn-type $ Fn String $ -> Unit
                          on-op $ schema/Op :api-data $ schema/parse-json-schema text
                        , &unit
                    space-x 8
                    button $ {} (:style ui/button) (:inner-text |Reset)
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn schema/Op $ -> Unit
                          -> Unit
                        d! $ schema/Op :reset
                    space-x 24
                    button $ {} (:style ui/button) (:inner-text |Array)
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn schema/Op $ -> Unit
                          -> Unit
                        d! $ schema/Op :wrap-array
                    space-x 8
                    button $ {} (:style ui/button) (:inner-text |Object)
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn schema/Op $ -> Unit
                          -> Unit
                        d! $ schema/Op :wrap-object
                    space-x 8
                    button $ {} (:style ui/button) (:inner-text "|Set bool")
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn schema/Op $ -> Unit
                          -> Unit
                        d! $ schema/Op :set-bool
                  space-x 0
                  div ({})
                    button $ {} (:style ui/button) (:inner-text "|Copy Text")
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn schema/Op $ -> Unit
                          -> Unit
                          :features :io :js-ffi
                        let
                            text $ match api-data
                              (:some data)
                                json:pretty $ schema/json->core-json data
                              (:none) |null
                            copy-fn $ js-cast copy! $ Fn String (-> Unit)
                          copy-fn text
                          js/console.log |Copied text
                        , &unit
                  space-x 0
                  div ({})
                    button $ {} (:style ui/button) (:inner-text "|Copy Tree")
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn schema/Op $ -> Unit
                          -> Unit
                        d! $ schema/Op :copy
                    space-x 4
                    match (:clipboard store)
                      (:some clipboard)
                        if (schema/has-json-value? clipboard)
                          Some $ <>
                            decode-map-as
                              .unwrap-or
                                match clipboard
                                  (Map m) (get m |type)
                                  _ None
                                , |
                              , 'String
                            {} (:font-family ui/font-fancy)
                              :color $ hsl 0 0 70
                          , None
                      (:none) None
                    space-x 4
                    button $ {} (:style ui/button) (:inner-text "|Paste Tree")
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn schema/Op $ -> Unit
                          -> Unit
                        d! $ schema/Op :paste
                  space-x 0
                  comp-named (>> states :named) (:memory store) (app.updater/focused-value store) on-op
                .render prompt-plugin
                if dev?
                  Some $ comp-typed-reel (>> states :reel) reel ({}) on-control
                  , None
          :examples $ []
          :schema $ quote $ Fn (reel.typed/State schema/Op schema/Store)
            Fn reel.typed/Control (-> Unit) (:features :io :state)
            Fn schema/Op $ -> Unit
            -> respo.schema/Component
            :features :io :js-ffi :state
        'comp-json-block $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-json-block (data path focus)
            match
              match (get data |type)
                (:some value)
                  .unwrap-or (try-decode-map-as value String) |
                (:none) |
              |object $ let
                  required-fields $ decode-map-as
                    match (get data |required)
                      (:some value) value
                      (:none) ([])
                    List String
                div
                  {} $ :style $ .merge style-block
                    {} $ :flex-direction |column
                    if (= path focus)
                      {} (:border-radius |8px)
                        :background-color $ hsl 0 0 97
                      {}
                  span $ {}
                    :style $ {} (:cursor |pointer) (:font-family ui/font-fancy)
                    :inner-text |Object
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn schema/Op $ -> Unit
                        -> Unit
                      d! $ schema/Op :focus path
                  keyed->
                    {} $ :style $ {} (:margin-left |8px)
                    let
                        properties $ decode-map-as
                          match (get data |properties)
                            (:some value) value
                            (:none) ({})
                          Map String schema/JsonValue
                      map
                        .to-list $ keys properties
                        fn (k)
                          let
                              v $ .unwrap $ get properties k
                            keyed-element k $ div
                              {} $ :style ui/row
                              div
                                {} $ :style $ {} (:font-family ui/font-code)
                                  :color $ hsl 200 90 60
                                if
                                  -> required-fields $ .includes? k
                                  Some $ <> |* $ {} (:color |red)
                                  , None
                                <> k
                              space-x 8
                              comp-json-block
                                schema-node $ Some v
                                conj (conj path |properties) k
                                , focus
              |array $ div
                {} $ :style $ .merge ui/row style-block
                  if (= path focus)
                    {} (:border-radius |8px)
                      :background-color $ hsl 0 0 97
                    {}
                span $ {}
                  :style $ {} (:cursor |pointer) (:font-family ui/font-fancy)
                  :on-click $ fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn schema/Op $ -> Unit
                      -> Unit
                    d! $ schema/Op :focus path
                  :inner-text |Array
                space-x 8
                comp-json-block
                  schema-node $ get data |items
                  conj path |items
                  , focus
              |string $ comp-literal data path $ = path focus
              |number $ comp-literal data path $ = path focus
              |integer $ comp-literal data path $ = path focus
              |boolean $ comp-literal data path $ = path focus
              _ $ div ({})
                do (js/console.warn "|Unkown data" data)
                  <> $ str "|Unknown data: data"
          :examples $ []
          :schema $ quote $ Fn (Map String schema/JsonValue) (List String) (List String) (-> respo.schema/Element) (:features :js-ffi)
        'comp-literal $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-literal (rule path focused?)
            div
              {} $ :style $ .merge style-literal
                if focused?
                  {} (:border-radius |8px)
                    :background-color $ hsl 0 0 97
                  {}
              span $ {}
                :style $ {} $ :font-family ui/font-fancy
                :on-click $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn schema/Op $ -> Unit
                    -> Unit
                  d! $ schema/Op :focus path
                :inner-text $ match (get rule |type)
                  (:some t)
                    .unwrap-or (schema/json->text t) |
                  (:none) |
              match (get rule |mock)
                (:some mock)
                  Some $ span $ {}
                    :style $ {} (:margin-left |8px) (:font-size |10px) (:font-family ui/font-code)
                      :color $ hsl 200 40 70
                    :inner-text $ match mock
                      (Map m)
                        match (get m |mock)
                          (:some mv)
                            .unwrap-or (schema/json->text mv) |
                          (:none) |
                      _ |
                (:none) None
              match (get rule |description)
                (:some desc)
                  Some $ <>
                    match desc
                      (String s) s
                      _ $ raise "|Expected string description"
                    {} (:margin-left |8px) (:font-size |12px)
                      :color $ hsl 0 0 80
                (:none) None
          :examples $ []
          :schema $ quote $ Fn (Map String schema/JsonValue) (List String) Bool (-> respo.schema/Element)
        'comp-named $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-named (states memory focus-data on-op)
            let
                states $ decode-map-as states $ Map app.schema/CursorKey app.schema/StateValue
                name-plugin $ use-prompt-with (>> states :name)
                  {} $ :text "|Name this item"
                  , prompt-state-op
              div ({})
                div ({})
                  button $ {} (:style ui/button) (:inner-text |Save)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op $ -> Unit
                        -> Unit
                      .show name-plugin d! $ fn (text)
                        fn-type $ Fn String $ -> Unit
                        on-op $ schema/Op :save-item text focus-data
                      , &unit
                keyed-> ({})
                  map
                    .to-list $ keys memory
                    fn (k)
                      let
                          item $ .unwrap $ get memory k
                        keyed-element k $ div ({})
                          span $ {}
                            :style $ {} (:cursor |pointer) (:color |blue)
                            :inner-text k
                            :on-click $ fn (e d!)
                              fn-type $ Fn respo.schema/RespoEvent
                                Fn schema/Op $ -> Unit
                                -> Unit
                              d! $ schema/Op :paste-with item
                          space-x 8
                          span $ {}
                            :style $ {} (:cursor |pointer) (:color |red)
                            :on-click $ fn (e d!)
                              fn-type $ Fn respo.schema/RespoEvent
                                Fn schema/Op $ -> Unit
                                -> Unit
                              d! $ schema/Op :remove-item k
                            :inner-text "|✕"
                .render name-plugin
          :examples $ []
          :schema $ quote $ Fn T
            Map String $ Option schema/JsonValue
            Option schema/JsonValue
            Fn schema/Op $ -> Unit
            -> respo.schema/Component
            :generics T
            :features :io :state
        'prompt-state-op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn prompt-state-op (cursor payload)
            schema/Op :states
              decode-map-as cursor $ List app.schema/CursorKey
              decode-map-as payload $ Map app.schema/CursorKey app.schema/WidgetField
          :examples $ []
          :schema $ quote $ Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) (-> schema/Op) (:open :decode)
          :tests $ [] $ %{} 'TestEntry (:name |accepts-prompt-state)
            :code $ quote $ do
              assert=
                schema/Op :states ([] :prompt :modal)
                  {} (:show? false) (:text |draft)
                prompt-state-op ([] :prompt :modal)
                  {} (:show? false) (:text |draft)
              assert=
                schema/Op :states ([] :name)
                  {} $ :show? true
                prompt-state-op ([] :name)
                  {} $ :show? true
            :tags $ #{} :unit
        'schema-node $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn schema-node (value)
            match value
              (:none) ({})
              (:some node)
                match node
                  (app.schema/JsonNull _) ({})
                  (Map fields) fields
                  _ $ decode-map-as node $ Map String schema/JsonValue
          :examples $ []
          :schema $ quote $ Fn (Option schema/JsonValue)
            -> $ Map String schema/JsonValue
        'style-block $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-block
            {}
              :border-left $ str "|1px solid " $ hsl 0 0 90
              :padding-left |8px
              :display |inline-flex
          :examples $ []
          :schema $ quote $ Map Tag String
        'style-literal $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-literal
            {} (:cursor |pointer) (:padding "|2px 4px")
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require (respo-ui.core :as ui)
            respo-ui.core :refer $ hsl
            respo.core :refer $ defcomp keyed-> keyed-element <> >> div button span
            respo.comp.space :refer $ space-x space-y
            reel.comp.reel :refer $ comp-typed-reel
            app.config :refer $ dev?
            respo-alerts.core :refer $ use-prompt-with
            app.schema :as schema
            |copy-text-to-clipboard :default copy!
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} $ :storage-key |workflow
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *reel
            typed/State :base schema/store :store schema/store :records ([]) :pointer None :stopped? false :display? false :merged? false
          :examples $ []
          :schema $ quote $ Ref (typed/State schema/Op schema/Store)
        '*storage-ready? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *storage-ready? false
          :examples $ []
          :schema $ quote $ Ref Bool
        'dispatch! $ %{} 'CodeEntry
          :doc "|Records a named application Op or applies a named Reel Control."
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ println |Dispatch: op
            reset! *reel $ match op
              (reel.typed/Control control) (typed/apply-control updater @*reel control)
              (app.schema/Op action)
                typed/record-op updater @*reel action (generate-id!) (host/now-ms)
            render-app!
            , &unit
          :examples $ []
          :schema $ quote $ Fn schema/ResolvedOp (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            println "|Running mode:" $ if config/dev? |dev |release
            when config/dev? $ calcit.js/load-console-formatter!
            render-app!
            when config/dev? $ listen-devtools! |k on-control!
            browser/add-event-listener! |beforeunload $ fn (event) (persist-storage!)
            browser/set-interval! persist-storage! 60000
            match
              try-js $ do
                match
                  browser/storage-get $ .unwrap $ get config/site :storage-key
                  (:some raw)
                    dispatch! $ schema/Op :hydrate-storage $ schema/parse-edn-store raw
                  (:none) &unit
                reset! *storage-ready? true
              (:ok _) &unit
              (:err message)
                do (reset! *storage-ready? false)
                  show-hud! |error $ str "|Restore failed; automatic saving is paused to protect saved data. " message
            println "|App started."
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def mount-target
            .unwrap $ dom/query-selector |.app
          :examples $ []
          :schema $ quote respo.dom/DomElement
        'on-control! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-control! (control) (dispatch! control)
          :examples $ []
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :js-ffi :state)
        'persist-storage! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn persist-storage! ()
            when @*storage-ready? $ match
              try-js $ browser/storage-set!
                .unwrap $ get config/site :storage-key
                edn:format $ schema/serialize-store-edn $ :store @*reel
              (:ok _) &unit
              (:err message)
                show-hud! |error $ str "|Could not save locally: " message
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!)
                reset! *reel $ typed/refresh updater @*reel schema/store
                render-app!
                show-hud! |ok~ |Ok
              let
                  f $ js-cast hud! $ Fn String (JsNullish JsObject) (-> Unit)
                f |error build-errors
            println |Reloaded
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render-with! mount-target
              fn () $ comp-container @*reel on-control! $ fn (op)
                fn-type $ Fn schema/Op $ -> Unit
                dispatch! op
              fn (raw)
                fn-type $ Fn *dispatch-op $ -> Unit
                dispatch! $ schema/normalize-op raw
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'show-hud! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn show-hud! (kind message)
            let
                f $ js-cast hud! $ Fn String String (-> Unit)
              f kind message
            , &unit
          :examples $ []
          :schema $ quote $ Fn String String (-> Unit) (:features :io :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            respo.core :refer $ render-with! clear-cache!
            respo.ffi.browser :as dom
            app.comp.container :refer $ comp-container
            app.updater :refer $ updater
            app.schema :as schema
            reel.util :refer $ listen-devtools!
            reel.typed :as typed
            app.config :as config
            js-ffi.browser :as browser
            js-ffi.shared :as host
            |./calcit.build-errors :default build-errors
            |bottom-tip :default hud!
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'CursorKey $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion CursorKey Tag String Number
          :examples $ []
          :schema $ quote UnionDef
        'JsonNull $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum JsonNull (:null)
          :examples $ []
          :schema $ quote EnumDef
        'JsonValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion JsonValue Bool Number String JsonNull LegacyValue (List JsonValue) (Map String JsonValue)
          :examples $ []
          :schema $ quote UnionDef
        'LegacyValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum LegacyValue (:nil) (:bool Bool) (:number Number) (:string String) (:tag Tag) (:symbol Symbol)
            :list $ List LegacyValue
            :set $ Set LegacyValue
            :map $ Map LegacyValue LegacyValue
            :tuple Tag $ List LegacyValue
          :examples $ []
          :schema $ quote EnumDef
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op
            :states (List app.schema/CursorKey) WidgetState
            :api-data $ Map String JsonValue
            :reset
            :wrap-object
            :wrap-array
            :set-bool
            :copy
            :paste
            :focus $ List String
            :paste-with $ Option JsonValue
            :save-item String $ Option JsonValue
            :remove-item String
            :hydrate-storage app.schema/Store
          :examples $ []
          :schema $ quote EnumDef
        'ResolvedOp $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion ResolvedOp Op reel.typed/Control
          :examples $ []
          :schema $ quote UnionDef
        'StateValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion StateValue Bool Number String Tag JsonNull (List StateValue) (Map app.schema/CursorKey StateValue)
          :examples $ []
          :schema $ quote UnionDef
        'Store $ %{} 'CodeEntry
          :doc "|Root application state. Swagger values and heterogeneous Respo state remain honest open boundaries; extra preserves unknown legacy root fields."
          :code $ quote $ defstruct Store
            :states $ Map app.schema/CursorKey app.schema/StateValue
            :api-data $ Option $ Map String JsonValue
            :version-0 $ Option $ Map String JsonValue
            :focus $ List String
            :clipboard $ Option JsonValue
            :memory $ Map String $ Option JsonValue
            :extra $ Map Tag app.schema/LegacyValue
          :examples $ []
          :schema $ quote StructDef
          :tests $ []
            %{} 'TestEntry (:name |legacy-extra-fields-and-memory)
              :code $ quote $ let
                  json-null $ to-json $ JsonNull :null
                  raw $ assoc
                    assoc (serialize-store store) :custom $ {} $ :retained true
                    , :memory $ {} (|empty json-null) (|boolean false)
                  checked $ decode-store raw
                assert= raw $ serialize-store checked
                assert= None $ :api-data checked
                assert=
                  Some $ Some false
                  get (:memory checked) |boolean
              :tags $ #{} :unit
            %{} 'TestEntry (:name |rejects-malformed-focus)
              :code $ quote $ assert |invalid-focus-rejected
                try
                  do
                    decode-store $ assoc (serialize-store store) :focus $ [] 7
                    , false
                  fn (message)
                    fn-type $ Fn String $ -> Bool
                    includes? message "|expected string"
              :tags $ #{} :unit
            %{} 'TestEntry (:name |saved-map-roundtrip)
              :code $ quote $ let
                  json-null $ to-json $ JsonNull :null
                  checked $ decode-store $ assoc (serialize-store store) :api-data
                    {} (|type |object)
                      |x-extension $ [] 1 false json-null
                  restored $ parse-edn-store $ format-cirru-edn (serialize-store checked)
                assert= (serialize-store checked) (serialize-store restored)
              :tags $ #{} :unit
            %{} 'TestEntry (:name |rejects-boolean-state-key)
              :code $ quote $ assert |reject-boolean-state-key
                try
                  do
                    decode-store $ assoc (serialize-store store) :states $ {} (true false)
                    , false
                  fn (message)
                    fn-type $ Fn String $ -> Bool
                    includes? message |CursorKey
              :tags $ #{} :unit
        'WidgetField $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion WidgetField Bool String
          :examples $ []
          :schema $ quote UnionDef
        'WidgetState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion WidgetState Bool (Map CursorKey WidgetField)
          :examples $ []
          :schema $ quote UnionDef
        'assoc-wire-field $ %{} 'CodeEntry
          :doc "|Write an optional value to the legacy wire Map, keeping an explicit nil for absent values."
          :code $ quote $ defn assoc-wire-field (target key value)
            match value
              (:some item) (.assoc target key item)
              (:none) (.assoc target key nil)
          :examples $ []
          :schema $ quote $ Fn (Map K Dynamic) K (Option T)
            -> $ Map K Dynamic
            :generics K T
            :open :reflect
        'core-json->json $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn core-json->json (v)
            match v
              (:null) (JsonNull :null)
              (:bool b) b
              (:number n) n
              (:string s) s
              (:array xs) (map xs core-json->json)
              (:object m)
                filter-map-kv m $ fn (k item)
                  MapEntryDecision :keep k $ core-json->json item
          :examples $ []
          :schema $ quote $ Fn calcit.core/JsonValue (-> JsonValue)
        'cursor-key->edn $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn cursor-key->edn (k)
            match k
              (Tag t)
                EdnValue :tag $ .to-string t
              (String s) (EdnValue :string s)
              (Number n) (EdnValue :number n)
          :examples $ []
          :schema $ quote $ Fn CursorKey (-> EdnValue)
        'decode-store $ %{} 'CodeEntry
          :doc "|Validate the existing flat Map archive and construct the current Store. Persistence retains the legacy Map format."
          :code $ quote $ defn decode-store (raw)
            let
                fields $ decode-map-as raw $ Map Tag Dynamic
              Store :states
                decode-map-as
                  .unwrap-or (get fields :states) ({})
                  Map app.schema/CursorKey app.schema/StateValue
                , :api-data
                  optional-schema $ get fields :api-data
                  , :version-0
                    optional-schema $ get fields :version-0
                    , :focus
                      decode-map-as
                        .unwrap-or (get fields :focus) ([])
                        List String
                      , :clipboard
                        match (get fields :clipboard)
                          (:some value)
                            if (nil? value) None $ Some $ from-json value
                          (:none) None
                        , :memory
                          filter-map-kv
                            decode-map-as
                              .unwrap-or (get fields :memory) ({})
                              Map String Dynamic
                            fn (name item)
                              MapEntryDecision :keep name $ if (nil? item) None $ Some (from-json item)
                          , :extra $ filter-map-kv
                            dissoc
                              dissoc
                                dissoc
                                  dissoc
                                    dissoc (dissoc fields :states) :api-data
                                    , :version-0
                                  , :focus
                                , :clipboard
                              , :memory
                            fn (k v)
                              MapEntryDecision :keep k $ raw->legacy v
          :examples $ []
          :schema $ quote $ Fn V (-> Store) (:generics V) (:open :decode)
          :tests $ [] $ %{} 'TestEntry (:name |preserves-non-json-extensions)
            :code $ quote $ let
                json-null $ to-json $ JsonNull :null
                source $ {} (|type |object)
                  |extensions $ [] :legacy 'symbol (#{} 1)
                    {} $ :tag-key false
                    [] :legacy json-null
                raw $ assoc (serialize-store store) :api-data source
              assert= raw $ serialize-store $ decode-store raw
        'decode-store-edn $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-store-edn (raw)
            match raw
              (:map m)
                let
                    states $ match
                      get m $ EdnValue :tag |states
                      (:some v)
                        match v
                          (:map sm)
                            foldl (&map:to-list sm) ({})
                              fn (acc pair)
                                assoc acc
                                  edn->cursor-key $ &list:nth pair 0
                                  edn->state $ &list:nth pair 1
                          _ $ raise "|Expected map for :states"
                      (:none) ({})
                    opt-schema $ fn (key-name)
                      fn-type $ Fn String $ ->
                        Option $ Map String JsonValue
                      match
                        get m $ EdnValue :tag key-name
                        (:some v)
                          match v
                            (:nil) None
                            _ $ Some $ edn->string-map v
                        (:none) None
                    focus $ match
                      get m $ EdnValue :tag |focus
                      (:some v)
                        match v
                          (:list xs)
                            map xs $ fn (item)
                              match item
                                (:string s) s
                                _ $ raise "|expected string in :focus"
                          _ $ raise "|Expected list for :focus"
                      (:none) ([])
                    clipboard $ match
                      get m $ EdnValue :tag |clipboard
                      (:some v)
                        match v
                          (:nil) None
                          _ $ Some $ edn->json v
                      (:none) None
                    memory $ match
                      get m $ EdnValue :tag |memory
                      (:some v)
                        match v
                          (:map mm)
                            foldl (&map:to-list mm) ({})
                              fn (acc pair)
                                match (&list:nth pair 0)
                                  (:string k)
                                    assoc acc k $ match (&list:nth pair 1)
                                      (:nil) None
                                      _ $ Some $ edn->json (&list:nth pair 1)
                                  _ $ raise "|Expected string key in :memory"
                          _ $ raise "|Expected map for :memory"
                      (:none) ({})
                    known $ #{} |states |api-data |version-0 |focus |clipboard |memory
                    extra $ foldl (&map:to-list m) ({})
                      fn (acc pair)
                        match (&list:nth pair 0)
                          (:tag k)
                            if (includes? known k) acc $ assoc acc (to-tag k)
                              edn->legacy $ &list:nth pair 1
                          _ $ raise "|Expected tag key in store"
                  Store :states states :api-data (opt-schema |api-data) :version-0 (opt-schema |version-0) :focus focus :clipboard clipboard :memory memory :extra extra
              _ $ raise "|Expected map for Store"
          :examples $ []
          :schema $ quote $ Fn EdnValue (-> Store)
        'edn->cursor-key $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn edn->cursor-key (v)
            match v
              (:tag s) (to-tag s)
              (:string s) s
              (:number n) n
              _ $ raise "|Expected CursorKey in :states"
          :examples $ []
          :schema $ quote $ Fn EdnValue (-> CursorKey)
        'edn->json $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn edn->json (v)
            match v
              (:nil) (JsonNull :null)
              (:bool b) b
              (:number n) n
              (:string s) s
              (:list xs) (map xs edn->json)
              (:map m)
                let
                    all-strings? $ every? (&map:to-list m)
                      fn (pair)
                        match (&list:nth pair 0)
                          (:string _) true
                          _ false
                  if all-strings?
                    foldl (&map:to-list m) ({})
                      fn (acc pair)
                        match (&list:nth pair 0)
                          (:string k)
                            assoc acc k $ edn->json $ &list:nth pair 1
                          _ acc
                    edn->legacy v
              _ $ edn->legacy v
          :examples $ []
          :schema $ quote $ Fn EdnValue (-> JsonValue)
        'edn->legacy $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn edn->legacy (v)
            match v
              (:nil) (LegacyValue :nil)
              (:bool b) (LegacyValue :bool b)
              (:number n) (LegacyValue :number n)
              (:string s) (LegacyValue :string s)
              (:tag t)
                LegacyValue :tag $ to-tag t
              (:symbol sym)
                LegacyValue :symbol $ turn-symbol sym
              (:list xs)
                LegacyValue :list $ map xs edn->legacy
              (:set xs)
                LegacyValue :set $ map xs edn->legacy
              (:map m)
                LegacyValue :map $ foldl (&map:to-list m) ({})
                  fn (acc pair)
                    assoc acc
                      edn->legacy $ &list:nth pair 0
                      edn->legacy $ &list:nth pair 1
          :examples $ []
          :schema $ quote $ Fn EdnValue (-> LegacyValue)
        'edn->raw $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn edn->raw (v)
            match v
              (:nil) nil
              (:bool b) b
              (:number n) n
              (:string s) s
              (:tag t) (to-tag t)
              (:symbol sym) (turn-symbol sym)
              (:list xs) (map xs edn->raw)
              (:set xs) (map xs edn->raw)
              (:map m)
                foldl (&map:to-list m) ({})
                  fn (acc pair)
                    assoc acc
                      edn->raw $ &list:nth pair 0
                      edn->raw $ &list:nth pair 1
          :examples $ []
          :schema $ quote $ Fn EdnValue (-> Dynamic) (:open :reflect)
        'edn->state $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn edn->state (v)
            match v
              (:nil) (JsonNull :null)
              (:bool b) b
              (:number n) n
              (:string s) s
              (:tag t) (to-tag t)
              (:list xs) (map xs edn->state)
              (:map m)
                foldl (&map:to-list m) ({})
                  fn (acc pair)
                    assoc acc
                      edn->cursor-key $ &list:nth pair 0
                      edn->state $ &list:nth pair 1
              _ $ raise "|Unsupported state value in archive"
          :examples $ []
          :schema $ quote $ Fn EdnValue (-> StateValue)
        'edn->string-map $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn edn->string-map (v)
            match v
              (:map m)
                foldl (&map:to-list m) ({})
                  fn (acc pair)
                    match (&list:nth pair 0)
                      (:string k)
                        assoc acc k $ edn->json $ &list:nth pair 1
                      _ $ raise "|Expected string key in schema map"
              _ $ raise "|Expected map for schema"
          :examples $ []
          :schema $ quote $ Fn EdnValue
            -> $ Map String JsonValue
        'from-json $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn from-json (raw)
            cond
                nil? raw
                JsonNull :null
              (list? raw) (map raw from-json)
              (map? raw)
                match
                  try-decode-map-as raw $ Map String Dynamic
                  (:ok fields)
                    filter-map-kv fields $ fn (key value)
                      MapEntryDecision :keep key $ from-json value
                  (:err _) (raw->legacy raw)
              (bool? raw) raw
              (number? raw) raw
              (string? raw) raw
              true $ raw->legacy raw
          :examples $ []
          :schema $ quote $ Fn Input (-> JsonValue) (:generics Input) (:open :decode)
        'has-json-value? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn has-json-value? (value)
            match value
              (JsonNull _) false
              (LegacyValue l)
                match l
                  (:nil) false
                  _ true
              _ true
          :examples $ []
          :schema $ quote $ Fn JsonValue (-> Bool)
        'json->core-json $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn json->core-json (v)
            match v
              (JsonNull _) (calcit.core/JsonValue :null)
              (LegacyValue l) (legacy->core-json l)
              (Bool b) (calcit.core/JsonValue :bool b)
              (Number n) (calcit.core/JsonValue :number n)
              (String s) (calcit.core/JsonValue :string s)
              (List xs)
                calcit.core/JsonValue :array $ map xs json->core-json
              (Map m)
                calcit.core/JsonValue :object $ filter-map-kv m $ fn (k item)
                  MapEntryDecision :keep k $ json->core-json item
          :examples $ []
          :schema $ quote $ Fn JsonValue (-> calcit.core/JsonValue)
        'json->edn $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn json->edn (v)
            match v
              (JsonNull _) (EdnValue :nil)
              (LegacyValue l) (legacy->edn l)
              (Bool b) (EdnValue :bool b)
              (Number n) (EdnValue :number n)
              (String s) (EdnValue :string s)
              (List xs)
                EdnValue :list $ map xs json->edn
              (Map m)
                EdnValue :map $ foldl (&map:to-list m) ({})
                  fn (acc pair)
                    assoc acc
                      EdnValue :string $ &list:nth pair 0
                      json->edn $ &list:nth pair 1
          :examples $ []
          :schema $ quote $ Fn JsonValue (-> EdnValue)
        'json->text $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn json->text (value)
            match value
              (String s) (Some s)
              (Number n)
                Some $ str n
              (Bool b)
                Some $ str b
              _ None
          :examples $ []
          :schema $ quote $ Fn JsonValue
            -> $ Option String
        'legacy->core-json $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn legacy->core-json (v)
            match v
              (:nil) (calcit.core/JsonValue :null)
              (:bool b) (calcit.core/JsonValue :bool b)
              (:number n) (calcit.core/JsonValue :number n)
              (:string s) (calcit.core/JsonValue :string s)
              (:tag t)
                calcit.core/JsonValue :string $ .to-string t
              (:symbol sym)
                calcit.core/JsonValue :string $ .to-string sym
              (:list xs)
                calcit.core/JsonValue :array $ map xs legacy->core-json
              (:set xs)
                calcit.core/JsonValue :array $ map (.to-list xs) legacy->core-json
              (:map m)
                calcit.core/JsonValue :object $ foldl (&map:to-list m) ({})
                  fn (acc pair)
                    fn-type $ Fn (Map String calcit.core/JsonValue) (Tuple LegacyValue LegacyValue)
                      -> $ Map String calcit.core/JsonValue
                    let
                        k $ match (&list:nth pair 0)
                          (:string s) s
                          (:tag t) (.to-string t)
                          (:symbol sym) (.to-string sym)
                          (:number n) (str n)
                          _ $ str $ &list:nth pair 0
                      assoc acc k $ legacy->core-json $ &list:nth pair 1
              (:tuple tag params)
                calcit.core/JsonValue :array $ prepend (map params legacy->core-json)
                  calcit.core/JsonValue :string $ .to-string tag
          :examples $ []
          :schema $ quote $ Fn LegacyValue (-> calcit.core/JsonValue)
        'legacy->edn $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn legacy->edn (v)
            match v
              (:nil) (EdnValue :nil)
              (:bool b) (EdnValue :bool b)
              (:number n) (EdnValue :number n)
              (:string s) (EdnValue :string s)
              (:tag t)
                EdnValue :tag $ .to-string t
              (:symbol sym)
                EdnValue :symbol $ .to-string sym
              (:list xs)
                EdnValue :list $ map xs legacy->edn
              (:set xs)
                EdnValue :set $ map xs legacy->edn
              (:map m)
                EdnValue :map $ foldl (&map:to-list m) ({})
                  fn (acc pair)
                    assoc acc
                      legacy->edn $ &list:nth pair 0
                      legacy->edn $ &list:nth pair 1
              (:tuple tag params)
                EdnValue :list $ prepend (map params legacy->edn)
                  EdnValue :tag $ .to-string tag
          :examples $ []
          :schema $ quote $ Fn LegacyValue (-> EdnValue)
        'legacy->raw $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn legacy->raw (v)
            match v
              (:nil) nil
              (:bool b) b
              (:number n) n
              (:string s) s
              (:tag t) t
              (:symbol sym) sym
              (:list xs) (map xs legacy->raw)
              (:set xs) (map xs legacy->raw)
              (:map m)
                foldl (&map:to-list m) ({})
                  fn (acc pair)
                    assoc acc
                      legacy->raw $ &list:nth pair 0
                      legacy->raw $ &list:nth pair 1
              (:tuple tag params)
                prepend (map params legacy->raw) tag
          :examples $ []
          :schema $ quote $ Fn LegacyValue (-> Dynamic) (:open :reflect)
        'normalize-op $ %{} 'CodeEntry
          :doc "|Accept application Op values and adapt legacy widget state events."
          :code $ quote $ defn normalize-op (op)
            cond
                not $ enum? op
                raise |Unknown-operation
              (= (enum-definition op) (Some Op))
                decode-map-as op 'app.schema/Op
              true $ match op
                (:states cursor data)
                  Op :states
                    decode-map-as cursor $ List app.schema/CursorKey
                    decode-map-as data WidgetState
                _ $ raise |Unknown-operation
          :examples $ []
          :schema $ quote $ Fn Input (-> Op) (:generics Input) (:open :decode)
          :tests $ [] $ %{} 'TestEntry (:name |checked-state-cursor)
            :code $ quote $ let
                cursor $ [] :dialog |name 0
              assert= (Op :states cursor false)
                normalize-op $ :: :states cursor false
              assert |reject-bool-cursor $ try
                do
                  normalize-op $ :: :states ([] true) false
                  , false
                fn (message)
                  fn-type $ Fn String $ -> Bool
                  includes? message |CursorKey
              assert= (Op :reset)
                normalize-op $ Op :reset
              assert |reject-anonymous-reset $ try
                do
                  normalize-op $ :: :reset
                  , false
                fn (message)
                  fn-type $ Fn String $ -> Bool
                  = message |Unknown-operation
              assert |reject-non-enum $ try
                do (normalize-op |invalid) false
                fn (message)
                  fn-type $ Fn String $ -> Bool
                  = message |Unknown-operation
            :tags $ #{} :unit
        'optional-schema $ %{} 'CodeEntry
          :doc "|Decode an optional saved API-data map into the recursive JsonValue union instead of leaving its values Dynamic."
          :code $ quote $ defn optional-schema (raw)
            match raw
              (:some value)
                if (nil? value) None $ Some $ schema-from-json value
              (:none) None
          :examples $ []
          :schema $ quote $ Fn (Option T)
            -> $ Option $ Map String JsonValue
            :generics T
            :open :decode
        'parse-edn-store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn parse-edn-store (raw-text)
            match (edn:parse raw-text)
              (:ok edn-val) (decode-store-edn edn-val)
              (:err msg) (raise msg)
          :examples $ []
          :schema $ quote $ Fn String (-> Store)
        'parse-json-schema $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn parse-json-schema (text)
            match (json:parse text)
              (:ok v)
                match v
                  (:object m)
                    filter-map-kv m $ fn (k item)
                      MapEntryDecision :keep k $ core-json->json item
                  _ $ raise "|Expected JSON object for schema"
              (:err msg) (raise msg)
          :examples $ []
          :schema $ quote $ Fn String
            -> $ Map String JsonValue
        'raw->legacy $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn raw->legacy (raw)
            cond
                nil? raw
                LegacyValue :nil
              (bool? raw) (LegacyValue :bool raw)
              (number? raw) (LegacyValue :number raw)
              (string? raw) (LegacyValue :string raw)
              (tag? raw) (LegacyValue :tag raw)
              (symbol? raw) (LegacyValue :symbol raw)
              (list? raw)
                LegacyValue :list $ map raw raw->legacy
              (set? raw)
                LegacyValue :set $ map raw raw->legacy
              (map? raw)
                LegacyValue :map $ foldl (&map:to-list raw) ({})
                  fn (acc pair)
                    assoc acc
                      raw->legacy $ &list:nth pair 0
                      raw->legacy $ &list:nth pair 1
              (enum? raw)
                LegacyValue :tuple
                  decode-map-as (&enum:nth raw 0) Tag
                  map
                    decode-map-as (&enum:params raw) (List Dynamic)
                    , raw->legacy
              true $ raise $ str "|Unsupported legacy value: " raw
          :examples $ []
          :schema $ quote $ Fn Input (-> LegacyValue) (:generics Input) (:open :decode)
        'read-tree $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn read-tree (value path)
            match (destruct-list path)
              (:none) (Some value)
              (:some key tail)
                match value
                  (Map fields)
                    match (get fields key)
                      (:some child) (read-tree child tail)
                      (:none) None
                  _ None
          :examples $ []
          :schema $ quote $ Fn JsonValue (List String)
            -> $ Option JsonValue
          :tests $ [] $ %{} 'TestEntry (:name |preserves-missing-string-child)
            :code $ quote $ assert= None
              read-tree
                schema-from-json $ {} $ |label |hello
                [] |label |child
        'schema-from-json $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn schema-from-json (raw)
            decode-map-as (from-json raw) (Map String JsonValue)
          :examples $ []
          :schema $ quote $ Fn Input
            -> $ Map String JsonValue
            :generics Input
        'serialize-store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn serialize-store (value)
            app.schema/assoc-wire-field
              app.schema/assoc-wire-field
                app.schema/assoc-wire-field
                  .merge
                    filter-map-kv (:extra value)
                      fn (k v)
                        MapEntryDecision :keep k $ legacy->raw v
                    {}
                      :states $ :states value
                      :focus $ :focus value
                      :memory $ filter-map-kv (:memory value)
                        fn (name item)
                          match item
                            (:some data)
                              MapEntryDecision :keep name $ to-json data
                            (:none) (MapEntryDecision :keep name nil)
                  , :api-data $ .map (:api-data value) to-json
                , :version-0 $ .map (:version-0 value) to-json
              , :clipboard $ .map (:clipboard value) to-json
          :examples $ []
          :schema $ quote $ Fn Store
            -> $ Map Tag Dynamic
            :open :reflect
        'serialize-store-edn $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn serialize-store-edn (value)
            let
                base $ foldl
                  &map:to-list $ :extra value
                  {}
                  fn (acc pair)
                    assoc acc
                      EdnValue :tag $ .to-string $ &list:nth pair 0
                      legacy->edn $ &list:nth pair 1
                states-edn $ EdnValue :map $ foldl
                  &map:to-list $ :states value
                  {}
                  fn (acc pair)
                    assoc acc
                      cursor-key->edn $ &list:nth pair 0
                      state->edn $ &list:nth pair 1
                focus-edn $ EdnValue :list $ map (:focus value)
                  fn (s) (EdnValue :string s)
                memory-edn $ EdnValue :map $ foldl
                  &map:to-list $ :memory value
                  {}
                  fn (acc pair)
                    assoc acc
                      EdnValue :string $ &list:nth pair 0
                      match (&list:nth pair 1)
                        (:some d) (json->edn d)
                        (:none) (EdnValue :nil)
                opt-schema-edn $ fn (opt)
                  fn-type $ Fn
                    Option $ Map String JsonValue
                    -> EdnValue
                  match opt
                    (:some m) (json->edn m)
                    (:none) (EdnValue :nil)
                clip-edn $ match (:clipboard value)
                  (:some c) (json->edn c)
                  (:none) (EdnValue :nil)
              EdnValue :map $ assoc
                assoc
                  assoc
                    assoc
                      assoc
                        assoc base (EdnValue :tag |states) states-edn
                        EdnValue :tag |focus
                        , focus-edn
                      EdnValue :tag |memory
                      , memory-edn
                    EdnValue :tag |api-data
                    opt-schema-edn $ :api-data value
                  EdnValue :tag |version-0
                  opt-schema-edn $ :version-0 value
                EdnValue :tag |clipboard
                , clip-edn
          :examples $ []
          :schema $ quote $ Fn Store (-> EdnValue)
        'state->edn $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn state->edn (v)
            match v
              (Bool b) (EdnValue :bool b)
              (Number n) (EdnValue :number n)
              (String s) (EdnValue :string s)
              (Tag t)
                EdnValue :tag $ .to-string t
              (JsonNull _) (EdnValue :nil)
              (List xs)
                EdnValue :list $ map xs state->edn
              (Map m)
                EdnValue :map $ foldl (&map:to-list m) ({})
                  fn (acc pair)
                    assoc acc
                      cursor-key->edn $ &list:nth pair 0
                      state->edn $ &list:nth pair 1
          :examples $ []
          :schema $ quote $ Fn StateValue (-> EdnValue)
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            Store :states
              {} $ :cursor $ []
              , :api-data None :version-0 None :focus ([]) :clipboard None :memory ({}) :extra $ {}
          :examples $ []
          :schema $ quote Store
        'to-json $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn to-json (value)
            match value
              (JsonNull _) nil
              (LegacyValue legacy) (legacy->raw legacy)
              (List items) (map items to-json)
              (Map fields)
                filter-map-kv fields $ fn (key item)
                  MapEntryDecision :keep key $ to-json item
              (Bool item) item
              (Number item) item
              (String item) item
          :examples $ []
          :schema $ quote $ Fn JsonValue (-> Dynamic) (:open :reflect)
        'write-tree $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn write-tree (tree path value)
            match (destruct-list path)
              (:none) value
              (:some key tail)
                match tree
                  (Map fields)
                    let
                        child $ .unwrap-or (get fields key) (JsonNull :null)
                      assoc fields key $ write-tree child tail value
                  (JsonNull _)
                    write-tree ({}) path value
                  _ $ raise "|Cannot write child path through non-map value"
          :examples $ []
          :schema $ quote $ Fn JsonValue (List String) JsonValue (-> JsonValue)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {}
        'focused-value $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn focused-value (store)
            match (:api-data store)
              (:some api)
                match
                  app.schema/read-tree api $ :focus store
                  (:some value)
                    match value
                      (app.schema/JsonNull _) None
                      _ $ Some value
                  (:none) None
              (:none) None
          :examples $ []
          :schema $ quote $ Fn app.schema/Store
            -> $ Option app.schema/JsonValue
        'put-focus $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn put-focus (store value)
            let
                api $ .unwrap-or (:api-data store) ({})
                updated $ decode-map-as
                  app.schema/write-tree api (:focus store) value
                  Map String app.schema/JsonValue
              struct-with store $ :api-data $ Some updated
          :examples $ []
          :schema $ quote $ Fn app.schema/Store app.schema/JsonValue (-> app.schema/Store)
        'updater $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor data)
                struct-with store $ :states $ decode-map-as
                  respo.cursor/update-state-tree (:states store) cursor data
                  Map app.schema/CursorKey app.schema/StateValue
              (:api-data data)
                struct-with store
                  :api-data $ Some data
                  :version-0 $ Some data
              (:reset)
                struct-with store $ :api-data $ :version-0 store
              (:focus path)
                struct-with store $ :focus path
              (:wrap-object)
                put-focus store $ {} (|type |object)
                  |properties $ .assoc ({}) |data $ .unwrap-or (focused-value store) (app.schema/JsonNull :null)
              (:wrap-array)
                put-focus store $ {} (|type |array)
                  |items $ .unwrap-or (focused-value store) (app.schema/JsonNull :null)
              (:set-bool)
                put-focus store $ {} $ |type |boolean
              (:copy)
                struct-with store $ :clipboard $ focused-value store
              (:paste)
                match (:clipboard store)
                  (:some item) (put-focus store item)
                  (:none) store
              (:paste-with data)
                match data
                  (:some item) (put-focus store item)
                  (:none) store
              (:save-item name tree)
                struct-with store $ :memory $ assoc (:memory store) name tree
              (:remove-item name)
                struct-with store $ :memory $ dissoc (:memory store) name
              (:hydrate-storage data) data
          :examples $ []
          :schema $ quote $ Fn app.schema/Store app.schema/Op String Number (-> app.schema/Store) (:features :js-ffi)
          :tests $ []
            %{} 'TestEntry (:name |focus-edit-copy-reset-and-memory)
              :code $ quote $ let
                  json-null $ app.schema/to-json $ app.schema/JsonNull :null
                  initial app.schema/store
                  source $ {} (|type |object)
                    |properties $ {} $ |flag
                      {} (|type |string)
                        |x-extension $ [] false json-null
                  loaded $ updater initial
                    app.schema/Op :api-data $ app.schema/schema-from-json source
                    , |load 1
                  focused $ updater loaded
                    app.schema/Op :focus $ [] |properties |flag
                    , |focus 2
                  wrapped $ updater focused (app.schema/Op :wrap-array) |wrap 3
                  copied $ updater wrapped (app.schema/Op :copy) |copy 4
                  changed $ updater copied (app.schema/Op :set-bool) |bool 5
                  pasted $ updater changed (app.schema/Op :paste) |paste 6
                  reset $ updater pasted (app.schema/Op :reset) |reset 7
                  saved $ updater reset (app.schema/Op :save-item |nullable None) |save 8
                  removed $ updater saved (app.schema/Op :remove-item |nullable) |remove 9
                assert= (Some |array)
                  .map
                    app.schema/read-tree
                      .unwrap $ :api-data wrapped
                      [] |properties |flag |type
                    , app.schema/to-json
                assert=
                  Some $ [] false json-null
                  .map
                    app.schema/read-tree
                      .unwrap $ :api-data wrapped
                      [] |properties |flag |items |x-extension
                    , app.schema/to-json
                assert= (:api-data wrapped) (:api-data pasted)
                assert= (Some source)
                  .map (:api-data reset) app.schema/to-json
                assert= (Some None)
                  get (:memory saved) |nullable
                assert= None $ get (:memory removed) |nullable
                assert= saved $ updater saved (app.schema/Op :paste-with None) |paste-empty 10
                let
                    pasted-false $ updater saved
                      app.schema/Op :paste-with $ Some false
                      , |paste-false 11
                  assert= (Some false)
                    .map
                      app.schema/read-tree
                        .unwrap $ :api-data pasted-false
                        [] |properties |flag
                      , app.schema/to-json
                assert= initial $ updater initial (app.schema/Op :paste) |empty 10
              :tags $ #{} :unit
            %{} 'TestEntry (:name |state-update-does-not-nest-store)
              :code $ quote $ let
                  initial app.schema/store
                  updated $ updater initial
                    app.schema/Op :states ([] :dialog |name)
                      {} $ :text |draft
                    , |state 1
                assert= (Some |draft)
                  match
                    get (:states updated) :dialog
                    (:some v1)
                      match v1
                        (Map m1)
                          match (get m1 |name)
                            (:some v2)
                              match v2
                                (Map m2)
                                  match (get m2 :data)
                                    (:some v3)
                                      match v3
                                        (Map m3) (get m3 :text)
                                        _ None
                                    (:none) None
                                _ None
                            (:none) None
                        _ None
                    (:none) None
                assert= false $ contains? (:states updated) :states
                assert= (:api-data initial) (:api-data updated)
              :tags $ #{} :unit
            %{} 'TestEntry (:name |copy-null-retains-empty-clipboard)
              :code $ quote $ let
                  json-null $ app.schema/to-json $ app.schema/JsonNull :null
                  loaded $ updater app.schema/store
                    app.schema/Op :api-data $ app.schema/schema-from-json $ {} (|type |object) (|nullable json-null)
                    , |load 1
                  focused $ updater loaded
                    app.schema/Op :focus $ [] |nullable
                    , |focus 2
                  copied $ updater focused (app.schema/Op :copy) |copy 3
                assert= None $ :clipboard copied
                assert= copied $ updater copied (app.schema/Op :paste) |paste 4
              :tags $ #{} :unit
            %{} 'TestEntry (:name |edits-under-null-and-preserves-archive)
              :code $ quote $ let
                  json-null $ app.schema/to-json $ app.schema/JsonNull :null
                  raw $ {} (|nullable json-null) (|flag false)
                  loaded $ updater app.schema/store
                    app.schema/Op :api-data $ app.schema/schema-from-json raw
                    , |load 1
                  focused $ updater loaded
                    app.schema/Op :focus $ [] |nullable |child
                    , |focus 2
                  edited $ updater focused
                    app.schema/Op :paste-with $ Some true
                    , |paste 3
                  archived $ app.schema/serialize-store edited
                assert=
                  Some $ {}
                    |nullable $ {} $ |child true
                    |flag false
                  get archived :api-data
                assert= (Some raw) (get archived :version-0)
                assert= edited $ app.schema/decode-store archived
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
          :require $ respo.cursor :refer $ update-state-map
