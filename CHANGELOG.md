# Changelog

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Changed

- Require Ruby 3.4 or newer (previously 3.0).
- Require Rack 3.2.9 or newer, the first release with no known security advisories.
- Require Rails 8.1.4.1 or newer (previously `activesupport` 5.2.6 or newer), the first release with no known security advisories. The gem now declares `actionpack` and `railties`, which it uses for `SnFoil::Rails::APIController`, the engine and the generators.
- `SnFoil::Rails::API::Create`, `Update` and `Destroy` render validation errors with `status: :unprocessable_content` instead of the `:unprocessable_entity` symbol that Rack 3.1 deprecated. The response is still `422`.

### Fixed

- `snfoil:deserializer` generates a deserializer. It looked for a `deserializer.erb` template that doesn't exist and failed. It now uses the JSON or JSONAPI template chosen by `--type` (default `json`).
- `snfoil:all` runs `snfoil:serializer` and `snfoil:deserializer`. It still called the removed `snfoil:jsonapi_serializer` and `snfoil:jsonapi_deserializer` generators.
- `snfoil:controller --type api` generates a controller. It looked for the removed `api_controller.erb` template and failed. Every controller now inherits from `SnFoil::Rails::APIController`, so `--type` has no effect.

## [1.1.4] - 2025-07-11

### Added

- `snfoil:serializer` generator, which scaffolds a plain serializer class with Blueprinter and Alba examples, since SnFoil no longer ships a serializer. ([#16](https://github.com/limited-effort/snfoil-rails/pull/16))
- `snfoil:deserializer` generator. It doesn't work in this release (see Known issues).

### Changed

- The `snfoil:controller` template inherits from `SnFoil::Rails::APIController` and uses `<Model>Serializer` and `<Model>Deserializer`.
- The `snfoil:context` template includes `SnFoil::CRUD::Context` and shows how to override its hooks or add actions.
- The `snfoil:searcher` template includes `SnFoil::Rails::Searcher`.
- The `snfoil:policy` template shows `permission` examples.

### Removed

- `snfoil:jsonapi_serializer` and `snfoil:jsonapi_deserializer` generators, replaced by `snfoil:serializer` and `snfoil:deserializer`.

### Known issues

- `snfoil:deserializer` fails because its `deserializer.erb` template is missing.
- `snfoil:all` fails because it still calls the removed `snfoil:jsonapi_serializer` and `snfoil:jsonapi_deserializer` generators.
- `snfoil:controller --type api` fails because its `api_controller.erb` template was removed.

All three are fixed in Unreleased.

## [1.1.2] - 2025-06-11

### Fixed

- Generators register as `snfoil:*` (for example `rails generate snfoil:all User`), matching the documentation. They previously registered as `sn_foil:*` and could not be run. ([#15](https://github.com/limited-effort/snfoil-rails/pull/15))
- `snfoil:all --skip-model` skips generating the model. ([#15](https://github.com/limited-effort/snfoil-rails/pull/15))

## [1.1.1] - 2025-04-25

### Changed

- `SnFoil::Rails::API::Destroy#render_destroy` responds to a successful destroy with `render status: :no_content` instead of `render json: {}, status: :no_content`. In a controller that inherits from `ActionController::Base` (rather than `ActionController::API`), this looks up a `destroy` template and raises `ActionView::MissingTemplate`. Override `render_destroy` to call `head :no_content` in that case. ([#14](https://github.com/limited-effort/snfoil-rails/pull/14))
- Require Ruby 3.0 or newer (previously 2.6).

## [1.1.0] - 2022-10-05

### Changed

- Require `snfoil` 1.1.0 or newer (previously 1.0.1). ([#13](https://github.com/limited-effort/snfoil-rails/pull/13))

## [1.0.2] - 2022-08-09

Rewrite on top of snfoil 1.x, snfoil-controller and snfoil-searcher. ([#12](https://github.com/limited-effort/snfoil-rails/pull/12))

### Added

- `SnFoil::Rails::APIController`, an `ActionController::API` that includes the new `SnFoil::Rails::API::Create`, `Show`, `Update`, `Destroy` and `Index` concerns, built on `SnFoil::Controller`.
- `SnFoil::Rails::Searcher`, which adds `order`, `order_by`, `distinct` and `includes` to `SnFoil::Searcher`.
- Index pagination with `page` and `per_page` params (10 per page by default, at most 1000) for results that respond to `page`, such as Kaminari scopes. The `page`, `pages`, `total` and `per` values are passed to the serializer as `meta`.
- The `include` param is parsed into an `include` option for the serializer.

### Changed

- Require Ruby 2.6 or newer.
- Depend on `snfoil` 1.x and `snfoil-controller` 1.1.1 or newer, instead of `snfoil` 0.8 and `jsonapi-serializer`.
- Code moved from `lib/sn_foil` to `lib/snfoil` (`require 'snfoil/rails'`).
- License changed from MIT to Apache-2.0.

### Removed

- `SnFoil::Controller::Base`, `SnFoil::Controller::API` and their concerns. Use `SnFoil::Rails::APIController`.
- `SnFoil::JsonapiSerializer` and the `jsonapi-serializer` dependency. Bring your own serializer.
- `SnFoil::JsonapiDeserializer`. Use `SnFoil::Deserializer::JSONAPI` from snfoil.
- This gem's `SnFoil::Searcher`. `SnFoil::Searcher` now comes from snfoil-searcher, and the ordering features moved to `SnFoil::Rails::Searcher`.
- `SnFoil::Configuration::LazyJsonapiSerializer`.

### Known issues

- Generators register as `sn_foil:*` instead of `snfoil:*`. Fixed in 1.1.2.
- The `snfoil:controller`, `snfoil:jsonapi_serializer` and `snfoil:jsonapi_deserializer` templates still reference `SnFoil::Controller::Base`, `SnFoil::Controller::API`, `SnFoil::JsonapiSerializer` and `SnFoil::JsonapiDeserializer`, which this release removed. Replaced in 1.1.4.

## [1.0.0] - 2022-08-08

This gem was published without any files and can't be used. Use 1.0.2.

## [1.0.0.pre.1] - 2022-05-23

This gem was published without any files and can't be used. Use 1.0.2.

## [0.9.0] - 2023-02-20

Last 0.x release, published after 1.1.0.

### Fixed

- Ruby 3 compatibility: `SnFoil::Controller::API#setup_options`, the index concern (`process_index`, `meta`) and `SnFoil::JsonapiDeserializer` relationship lookups pass hashes as keyword arguments instead of positional hashes, which raised `ArgumentError` on Ruby 3.

## [0.8.5] - 2021-09-15

### Changed

- A searcher's custom `order` method or block is always used. Previously it was skipped when the request sent `order_by` or `order`. ([#7](https://github.com/limited-effort/snfoil-rails/pull/7))

## [0.8.3] - 2021-09-14

### Changed

- `SnFoil::JsonapiSerializer` includes `JSONAPI::Serializer` instead of `FastJsonapi::ObjectSerializer`. Requires `jsonapi-serializer` 2.2 or newer. ([#6](https://github.com/limited-effort/snfoil-rails/pull/6))

### Fixed

- `SnFoil::Controller::API` create and update respect an explicit `deserialize: false` option. It was always forced to `true`.

## [0.8.2] - 2021-08-12

### Changed

- Require `activesupport` 5.2.6 or newer.

### Fixed

- `SnFoil::Searcher::ASC` and `DESC` are defined on the module, so including `SnFoil::Searcher` in more than one class no longer warns `already initialized constant` (a regression in 0.8.1). ([#1](https://github.com/limited-effort/snfoil-rails/pull/1))

## [0.8.1] - 2021-06-01

### Added

- `SnFoil::Configuration::LazyJsonapiSerializer`, meant to skip loading relationships that aren't requested in `include`. Its methods are defined on the module itself rather than as class methods, so including it has no effect.

### Changed

- Require Ruby 2.5 or newer.

## [0.8.0] - 2021-03-08

### Changed

- Require `snfoil` 0.8.

### Known issues

- `sn_foil:all` always runs `rails generate model`, even when the model exists or `--skip-model` is passed. `--skip-model` is fixed in 1.1.2.

## [0.7.1] - 2020-09-14

### Added

- Separate generators, each with templates and a `--path` option, which replace the single `sn_foil` generator: `sn_foil:all`, `sn_foil:context`, `sn_foil:controller` (`--type api` for an API controller), `sn_foil:jsonapi_serializer`, `sn_foil:jsonapi_deserializer`, `sn_foil:policy` and `sn_foil:searcher`. Namespaced models such as `Admin/User` are supported.

### Changed

- `SnFoil::Controller::API` passes `context_entity` (`current_entity`, falling back to `current_user`) to serializers as `current_entity`.

## [0.7.0] - 2020-07-27

### Changed

- Require `snfoil` 0.7.

## [0.5.5] - 2020-07-21

No changes other than the version number.

## [0.5.4] - 2020-07-01

No changes other than the version number.

## [0.5.3] - 2020-06-30

### Changed

- Depend on `jsonapi-serializer` 2.x instead of `fast_jsonapi` 1.x.
- Require `activesupport` 5.2.4.3 or newer.

## [0.5.2] - 2020-06-03

### Fixed

- Index `meta` reads `total_pages` and `total_count` from the paginated results. They were `nil` because `meta` received the unpaginated scope.

## [0.5.1] - 2020-04-16

### Changed

- Serializers receive the `controller_params` (or `params`) option merged with `current_entity` as `params`.

## [0.5.0] - 2020-04-16

### Added

- `SnFoil::Controller::API` passes `current_entity` to serializers in `params`.

### Changed

- Contexts are built with `context_entity`, which uses `current_entity` when defined and falls back to `current_user`.
- Require `snfoil` 0.5.

## [0.4.6] - 2020-03-27

### Fixed

- `SnFoil::Controller::API` renders validation errors as JSON with `422`. It called `render model.errors`, which doesn't render JSON.
- A successful destroy renders `json: {}` with `204`.

## [0.4.5] - 2020-03-19

### Fixed

- `SnFoil::JsonapiDeserializer` reads `local:id` from the resource itself and resolves relationships identified by `local:id` against `included`. The missing-id error names the relationship type.

## [0.4.4] - 2020-03-15

### Changed

- `SnFoil::JsonapiDeserializer` reads local ids from `local:id` instead of `lid`.

### Fixed

- A relationship with no `id` or `local:id` raises `ArgumentError`. It raised `NameError` because of a typo (`ArguementError`).

## [0.4.3] - 2020-03-12

### Fixed

- A searcher's `order` block runs in the searcher instance (`instance_exec`), so it can call searcher methods.

## [0.4.1] - 2020-03-04

### Added

- `lib/snfoil-rails.rb`, so `gem 'snfoil-rails'` loads the gem without an explicit `require`.

### Changed

- No longer depends on `rails` 5.1.x. Require `snfoil` 0.4.

## [0.3.0] - 2020-03-02

### Added

- `SnFoil::Controller::Base` (an `ActionController::Base`) and `SnFoil::Controller::API` with create, show, update, destroy and index concerns.
- `SnFoil::JsonapiSerializer` (built on `fast_jsonapi`) and `SnFoil::JsonapiDeserializer`.
- `sn_foil` generator (`rails generate sn_foil User`).
- A Rails engine, which replaces the Railtie.

### Changed

- The controller and searcher moved from `SnFoil::Rails::Controller::API` and `SnFoil::Rails::Searcher` to `SnFoil::Controller::API` and `SnFoil::Searcher`.
- Depend on `snfoil` 0.3 and `fast_jsonapi` 1.x.

### Known issues

- The `sn_foil` generator fails because its templates aren't included in the gem. Replaced by working generators in 0.7.1.

## [0.1.0] - 2020-02-07

- Initial release: `SnFoil::Rails::Controller::API` with CRUD concerns and `SnFoil::Rails::Searcher`, for Rails 5.1.
