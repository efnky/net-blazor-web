FROM mcr.microsoft.com/dotnet/sdk:9.0 AS builder
WORKDIR /src
COPY net-blazor-web.sln ./
COPY net-blazor-web/*.csproj ./net-blazor-web/
COPY net-blazor-web.Client/*.csproj ./net-blazor-web.Client/
COPY global.json ./
RUN dotnet restore net-blazor-web.sln
COPY . .
RUN dotnet publish net-blazor-web/net-blazor-web.csproj -c Release -o /app/publish --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:9.0
ENV DOTNET_RUNNING_IN_CONTAINER=true
ENV ASPNETCORE_URLS=http://+:5000
WORKDIR /app
COPY --from=builder /app/publish .
EXPOSE 5000
USER 1654
ENTRYPOINT ["dotnet", "net-blazor-web.dll"]