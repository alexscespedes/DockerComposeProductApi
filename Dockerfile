# STAGE 1 - Restore & Build

FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

COPY ./src/DockerComposeProductApi/DockerComposeProductApi.csproj ./DockerComposeProductApi/
RUN dotnet restore ./DockerComposeProductApi/DockerComposeProductApi.csproj

COPY ./src/DockerComposeProductApi ./DockerComposeProductApi
WORKDIR /src/DockerComposeProductApi
RUN dotnet publish -c Release -o /app/publish

# STAGE 2- Runtime Image

FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS runtime
WORKDIR /app

COPY --from=build /app/publish .
ENV ASPNETCORE_URLS=http://+:5000

EXPOSE 5000

ENTRYPOINT ["dotnet", "DockerComposeProductApi.dll"]