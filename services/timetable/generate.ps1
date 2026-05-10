$root = Resolve-Path "../../../"
docker run --rm `
  -v "${root}:/workspace" `
  openapitools/openapi-generator-cli generate `
  -i "/workspace/$(Resolve-Path "./openapi.yaml" | ForEach-Object { $_.Path.Replace($root.Path + '\', '').Replace('\','/') })" `
  -g php-symfony `
  -o "/workspace/backends/timetable/symfony/generated"