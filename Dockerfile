FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY src/AhmedTech.RemoteStudio.Shared/ src/AhmedTech.RemoteStudio.Shared/
COPY src/AhmedTech.RemoteStudio.Server/ src/AhmedTech.RemoteStudio.Server/
RUN dotnet publish src/AhmedTech.RemoteStudio.Server/AhmedTech.RemoteStudio.Server.csproj -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS runtime
WORKDIR /app
COPY --from=build /app/publish .
ENV ASPNETCORE_ENVIRONMENT=Production
EXPOSE 10000
ENTRYPOINT ["dotnet", "AhmedTech.RemoteStudio.Server.dll"]
