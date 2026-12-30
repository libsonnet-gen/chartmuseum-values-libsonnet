{
  bearerAuth: {
    secret: {
      // Default: `false`
      withEnabled(enabled): { bearerAuth+: { secret+: { enabled: enabled } } },
      // Default: `"chartmuseum-public-key"`
      withPublicKeySecret(publicKeySecret): { bearerAuth+: { secret+: { publicKeySecret: publicKeySecret } } },
    },
    withSecret(secret): { bearerAuth+: { secret: secret } },
    // **Note:** This function merges passed data with existing values
    withSecretMixin(secret): { bearerAuth+: { secret+: secret } },
  },
  deployment: {
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { deployment+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { deployment+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Chartmuseum Deployment annotations
    withAnnotations(annotations): { deployment+: { annotations: annotations } },
    // Chartmuseum Deployment annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { deployment+: { annotations+: annotations } },
    // additional volumes to mount
    withExtraVolumeMounts(extraVolumeMounts): { deployment+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // additional volumes to mount
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { deployment+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // additional volumes
    withExtraVolumes(extraVolumes): { deployment+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // additional volumes
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { deployment+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withLabels(labels): { deployment+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { deployment+: { labels+: labels } },
    // sidecarContainers for the Chartmuseum Can be used to add a proxy to the pod that does scanning for secrets, signing, authentication, validation of the chart's content, send notifications...
    withSidecarContainers(sidecarContainers): { deployment+: { sidecarContainers: sidecarContainers } },
    // sidecarContainers for the Chartmuseum Can be used to add a proxy to the pod that does scanning for secrets, signing, authentication, validation of the chart's content, send notifications...
    //
    // **Note:** This function merges passed data with existing values
    withSidecarContainersMixin(sidecarContainers): { deployment+: { sidecarContainers+: sidecarContainers } },
  },
  env: {
    // Stores Enviromnt Variable to secret key name mappings
    existingSecretMappings: {
      // password for basic http authentication
      withBasicAUTHPASS(basicAUTHPASS): { env+: { existingSecretMappings+: { BASIC_AUTH_PASS: basicAUTHPASS } } },
      // username for basic http authentication
      withBasicAUTHUSER(basicAUTHUSER): { env+: { existingSecretMappings+: { BASIC_AUTH_USER: basicAUTHUSER } } },
      // Redis requirepass server configuration
      withCacheREDISPASSWORD(cacheREDISPASSWORD): { env+: { existingSecretMappings+: { CACHE_REDIS_PASSWORD: cacheREDISPASSWORD } } },
      // GCP service account json file
      withGoogleCREDENTIALSJSON(googleCREDENTIALSJSON): { env+: { existingSecretMappings+: { GOOGLE_CREDENTIALS_JSON: googleCREDENTIALSJSON } } },
    },
    open: {
      // allow chart versions to be re-uploaded
      //
      // Default: `false`
      withAllowOVERWRITE(allowOVERWRITE): { env+: { open+: { ALLOW_OVERWRITE: allowOVERWRITE } } },
      // allow anonymous GET operations when auth is used
      //
      // Default: `false`
      withAuthANONYMOUSGET(authANONYMOUSGET): { env+: { open+: { AUTH_ANONYMOUS_GET: authANONYMOUSGET } } },
      // auth realm used for bearer auth
      withAuthREALM(authREALM): { env+: { open+: { AUTH_REALM: authREALM } } },
      // auth service used for bearer auth
      withAuthSERVICE(authSERVICE): { env+: { open+: { AUTH_SERVICE: authSERVICE } } },
      // enable bearer auth
      //
      // Default: `false`
      withBearerAUTH(bearerAUTH): { env+: { open+: { BEARER_AUTH: bearerAUTH } } },
      // cache store, can be one of: redis (leave blank for inmemory cache)
      withCACHE(cache): { env+: { open+: { CACHE: cache } } },
      // address of Redis service (host:port)
      withCacheREDISADDR(cacheREDISADDR): { env+: { open+: { CACHE_REDIS_ADDR: cacheREDISADDR } } },
      // Redis database to be selected after connect
      //
      // Default: `0`
      withCacheREDISDB(cacheREDISDB): { env+: { open+: { CACHE_REDIS_DB: cacheREDISDB } } },
      // form field which will be queried for the chart file content
      //
      // Default: `"chart"`
      withChartPOSTFORMFIELDNAME(chartPOSTFORMFIELDNAME): { env+: { open+: { CHART_POST_FORM_FIELD_NAME: chartPOSTFORMFIELDNAME } } },
      // absolute url for .tgzs in index.yaml
      withChartURL(chartURL): { env+: { open+: { CHART_URL: chartURL } } },
      // sets the base context path
      withContextPATH(contextPATH): { env+: { open+: { CONTEXT_PATH: contextPATH } } },
      // show debug messages
      //
      // Default: `false`
      withDEBUG(debug): { env+: { open+: { DEBUG: debug } } },
      // levels of nested repos for multitenancy. The default depth is 0 (singletenant server)
      //
      // Default: `0`
      withDEPTH(depth): { env+: { open+: { DEPTH: depth } } },
      // disable all routes prefixed with /api
      //
      // Default: `true`
      withDisableAPI(disableAPI): { env+: { open+: { DISABLE_API: disableAPI } } },
      // disable use of index-cache.yaml
      //
      // Default: `false`
      withDisableSTATEFILES(disableSTATEFILES): { env+: { open+: { DISABLE_STATEFILES: disableSTATEFILES } } },
      // enable Prometheus metrics
      //
      // Default: `false`
      withEnableMETRICS(enableMETRICS): { env+: { open+: { ENABLE_METRICS: enableMETRICS } } },
      // parallel scan limit for the repo indexer
      //
      // Default: `0`
      withIndexLIMIT(indexLIMIT): { env+: { open+: { INDEX_LIMIT: indexLIMIT } } },
      // output structured logs as json
      //
      // Default: `true`
      withLogJSON(logJSON): { env+: { open+: { LOG_JSON: logJSON } } },
      // form field which will be queried for the provenance file content
      //
      // Default: `"prov"`
      withProvPOSTFORMFIELDNAME(provPOSTFORMFIELDNAME): { env+: { open+: { PROV_POST_FORM_FIELD_NAME: provPOSTFORMFIELDNAME } } },
      // storage backend, can be one of: local, alibaba, amazon, google, microsoft, oracle
      //
      // Default: `"local"`
      withSTORAGE(storage): { env+: { open+: { STORAGE: storage } } },
      // oss bucket to store charts for alibaba storage backend
      withStorageALIBABABUCKET(storageALIBABABUCKET): { env+: { open+: { STORAGE_ALIBABA_BUCKET: storageALIBABABUCKET } } },
      // oss endpoint to store charts for alibaba storage backend
      withStorageALIBABAENDPOINT(storageALIBABAENDPOINT): { env+: { open+: { STORAGE_ALIBABA_ENDPOINT: storageALIBABAENDPOINT } } },
      // prefix to store charts for alibaba storage backend
      withStorageALIBABAPREFIX(storageALIBABAPREFIX): { env+: { open+: { STORAGE_ALIBABA_PREFIX: storageALIBABAPREFIX } } },
      // server side encryption algorithm for alibaba storage backend, can be one
      withStorageALIBABASSE(storageALIBABASSE): { env+: { open+: { STORAGE_ALIBABA_SSE: storageALIBABASSE } } },
      // s3 bucket to store charts for amazon storage backend
      withStorageAMAZONBUCKET(storageAMAZONBUCKET): { env+: { open+: { STORAGE_AMAZON_BUCKET: storageAMAZONBUCKET } } },
      // alternative s3 endpoint
      withStorageAMAZONENDPOINT(storageAMAZONENDPOINT): { env+: { open+: { STORAGE_AMAZON_ENDPOINT: storageAMAZONENDPOINT } } },
      // prefix to store charts for amazon storage backend
      withStorageAMAZONPREFIX(storageAMAZONPREFIX): { env+: { open+: { STORAGE_AMAZON_PREFIX: storageAMAZONPREFIX } } },
      // region of s3 bucket to store charts
      withStorageAMAZONREGION(storageAMAZONREGION): { env+: { open+: { STORAGE_AMAZON_REGION: storageAMAZONREGION } } },
      // server side encryption algorithm
      withStorageAMAZONSSE(storageAMAZONSSE): { env+: { open+: { STORAGE_AMAZON_SSE: storageAMAZONSSE } } },
      // gcs bucket to store charts for google storage backend
      withStorageGOOGLEBUCKET(storageGOOGLEBUCKET): { env+: { open+: { STORAGE_GOOGLE_BUCKET: storageGOOGLEBUCKET } } },
      // prefix to store charts for google storage backend
      withStorageGOOGLEPREFIX(storageGOOGLEPREFIX): { env+: { open+: { STORAGE_GOOGLE_PREFIX: storageGOOGLEPREFIX } } },
      // container to store charts for microsoft storage backend
      withStorageMICROSOFTCONTAINER(storageMICROSOFTCONTAINER): { env+: { open+: { STORAGE_MICROSOFT_CONTAINER: storageMICROSOFTCONTAINER } } },
      // prefix to store charts for microsoft storage backend
      withStorageMICROSOFTPREFIX(storageMICROSOFTPREFIX): { env+: { open+: { STORAGE_MICROSOFT_PREFIX: storageMICROSOFTPREFIX } } },
      // path to a CA cert bundle for your openstack endpoint
      withStorageOPENSTACKCACERT(storageOPENSTACKCACERT): { env+: { open+: { STORAGE_OPENSTACK_CACERT: storageOPENSTACKCACERT } } },
      // container to store charts for openstack storage backend
      withStorageOPENSTACKCONTAINER(storageOPENSTACKCONTAINER): { env+: { open+: { STORAGE_OPENSTACK_CONTAINER: storageOPENSTACKCONTAINER } } },
      // prefix to store charts for openstack storage backend
      withStorageOPENSTACKPREFIX(storageOPENSTACKPREFIX): { env+: { open+: { STORAGE_OPENSTACK_PREFIX: storageOPENSTACKPREFIX } } },
      // region of openstack container
      withStorageOPENSTACKREGION(storageOPENSTACKREGION): { env+: { open+: { STORAGE_OPENSTACK_REGION: storageOPENSTACKREGION } } },
      // oci bucket to store charts for oracle storage backend
      withStorageORACLEBUCKET(storageORACLEBUCKET): { env+: { open+: { STORAGE_ORACLE_BUCKET: storageORACLEBUCKET } } },
      // compartment id for for oracle storage backend
      withStorageORACLECOMPARTMENTID(storageORACLECOMPARTMENTID): { env+: { open+: { STORAGE_ORACLE_COMPARTMENTID: storageORACLECOMPARTMENTID } } },
      // prefix to store charts for oracle storage backend
      withStorageORACLEPREFIX(storageORACLEPREFIX): { env+: { open+: { STORAGE_ORACLE_PREFIX: storageORACLEPREFIX } } },
    },
    secret: {
      // password for basic http authentication
      withBasicAUTHPASS(basicAUTHPASS): { env+: { secret+: { BASIC_AUTH_PASS: basicAUTHPASS } } },
      // username for basic http authentication
      withBasicAUTHUSER(basicAUTHUSER): { env+: { secret+: { BASIC_AUTH_USER: basicAUTHUSER } } },
      // Redis requirepass server configuration
      withCacheREDISPASSWORD(cacheREDISPASSWORD): { env+: { secret+: { CACHE_REDIS_PASSWORD: cacheREDISPASSWORD } } },
      // GCP service account json file
      withGoogleCREDENTIALSJSON(googleCREDENTIALSJSON): { env+: { secret+: { GOOGLE_CREDENTIALS_JSON: googleCREDENTIALSJSON } } },
    },
    // Name of an existing secret to get the secret values ftom
    withExistingSecret(existingSecret): { env+: { existingSecret: existingSecret } },
    // Stores Enviromnt Variable to secret key name mappings
    withExistingSecretMappings(existingSecretMappings): { env+: { existingSecretMappings: existingSecretMappings } },
    // Stores Enviromnt Variable to secret key name mappings
    //
    // **Note:** This function merges passed data with existing values
    withExistingSecretMappingsMixin(existingSecretMappings): { env+: { existingSecretMappings+: existingSecretMappings } },
    withField(field): { env+: { field: field } },
    // **Note:** This function merges passed data with existing values
    withFieldMixin(field): { env+: { field+: field } },
    withOpen(open): { env+: { open: open } },
    // **Note:** This function merges passed data with existing values
    withOpenMixin(open): { env+: { open+: open } },
    withSecret(secret): { env+: { secret: secret } },
    // **Note:** This function merges passed data with existing values
    withSecretMixin(secret): { env+: { secret+: secret } },
  },
  // Adding secrets to tiller is not a great option, so If you want to use an existing secret that contains the json file, you can use the following entries
  gcp: {
    secret: {
      // Default: `false`
      withEnabled(enabled): { gcp+: { secret+: { enabled: enabled } } },
      // Secret key that holds the json value.
      //
      // Default: `"credentials.json"`
      withKey(key): { gcp+: { secret+: { key: key } } },
      // Name of the secret that contains the encoded json
      withName(name): { gcp+: { secret+: { name: name } } },
    },
    withSecret(secret): { gcp+: { secret: secret } },
    // **Note:** This function merges passed data with existing values
    withSecretMixin(secret): { gcp+: { secret+: secret } },
  },
  image: {
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Default: `"ghcr.io/helm/chartmuseum"`
    withRepository(repository): { image+: { repository: repository } },
    // Default: `"v0.16.1"`
    withTag(tag): { image+: { tag: tag } },
  },
  // Ingress for load balancer
  ingress: {
    // Transforms each element using the function f.
    mapHosts(f): { ingress+: { hosts: std.map(f, super.hosts) } },
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    withHosts(hosts): { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } },
    // **Note:** This function appends passed data to existing values
    withHostsMixin(hosts): { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } },
    // For Kubernetes >= 1.18 you should specify the ingress-controller via the field ingressClassName See https://kubernetes.io/blog/2020/04/02/improvements-to-the-ingress-api-in-kubernetes-1.18/#specifying-the-class-of-an-ingress
    withIngressClassName(ingressClassName): { ingress+: { ingressClassName: ingressClassName } },
    withLabels(labels): { ingress+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { ingress+: { labels+: labels } },
    // Default: `"ImplementationSpecific"`
    withPathType(pathType): { ingress+: { pathType: pathType } },
  },
  // Transforms each element using the function f.
  mapExtraArgs(f): { extraArgs: std.map(f, super.extraArgs) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  oracle: {
    secret: {
      // Secret key that holds the oci config
      //
      // Default: `"config"`
      withConfig(config): { oracle+: { secret+: { config: config } } },
      // Default: `false`
      withEnabled(enabled): { oracle+: { secret+: { enabled: enabled } } },
      // Secret key that holds the oci private key
      //
      // Default: `"key_file"`
      withKeyFile(keyFile): { oracle+: { secret+: { key_file: keyFile } } },
      // Name of the secret that contains the encoded config and key
      withName(name): { oracle+: { secret+: { name: name } } },
    },
    withSecret(secret): { oracle+: { secret: secret } },
    // **Note:** This function merges passed data with existing values
    withSecretMixin(secret): { oracle+: { secret+: secret } },
  },
  persistence: {
    pv: {
      capacity: {
        // Default: `"8Gi"`
        withStorage(storage): { persistence+: { pv+: { capacity+: { storage: storage } } } },
      },
      nfs: {
        withPath(path): { persistence+: { pv+: { nfs+: { path: path } } } },
        withServer(server): { persistence+: { pv+: { nfs+: { server: server } } } },
      },
      // Default: `"ReadWriteOnce"`
      withAccessMode(accessMode): { persistence+: { pv+: { accessMode: accessMode } } },
      withCapacity(capacity): { persistence+: { pv+: { capacity: capacity } } },
      // **Note:** This function merges passed data with existing values
      withCapacityMixin(capacity): { persistence+: { pv+: { capacity+: capacity } } },
      // Default: `false`
      withEnabled(enabled): { persistence+: { pv+: { enabled: enabled } } },
      withNfs(nfs): { persistence+: { pv+: { nfs: nfs } } },
      // **Note:** This function merges passed data with existing values
      withNfsMixin(nfs): { persistence+: { pv+: { nfs+: nfs } } },
      withPvname(pvname): { persistence+: { pv+: { pvname: pvname } } },
    },
    // Default: `"ReadWriteOnce"`
    withAccessMode(accessMode): { persistence+: { accessMode: accessMode } },
    // Default: `false`
    withEnabled(enabled): { persistence+: { enabled: enabled } },
    withLabels(labels): { persistence+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { persistence+: { labels+: labels } },
    // Default: `"/storage"`
    withPath(path): { persistence+: { path: path } },
    withPv(pv): { persistence+: { pv: pv } },
    // **Note:** This function merges passed data with existing values
    withPvMixin(pv): { persistence+: { pv+: pv } },
    // Default: `"8Gi"`
    withSize(size): { persistence+: { size: size } },
  },
  probes: {
    liveness: {
      // Default: `3`
      withFailureThreshold(failureThreshold): { probes+: { liveness+: { failureThreshold: failureThreshold } } },
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { probes+: { liveness+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { probes+: { liveness+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { probes+: { liveness+: { successThreshold: successThreshold } } },
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { probes+: { liveness+: { timeoutSeconds: timeoutSeconds } } },
    },
    livenessHttpGetConfig: {
      // Default: `"HTTP"`
      withScheme(scheme): { probes+: { livenessHttpGetConfig+: { scheme: scheme } } },
    },
    readiness: {
      // Default: `3`
      withFailureThreshold(failureThreshold): { probes+: { readiness+: { failureThreshold: failureThreshold } } },
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { probes+: { readiness+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { probes+: { readiness+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { probes+: { readiness+: { successThreshold: successThreshold } } },
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { probes+: { readiness+: { timeoutSeconds: timeoutSeconds } } },
    },
    readinessHttpGetConfig: {
      // Default: `"HTTP"`
      withScheme(scheme): { probes+: { readinessHttpGetConfig+: { scheme: scheme } } },
    },
    withLiveness(liveness): { probes+: { liveness: liveness } },
    withLivenessHttpGetConfig(livenessHttpGetConfig): { probes+: { livenessHttpGetConfig: livenessHttpGetConfig } },
    // **Note:** This function merges passed data with existing values
    withLivenessHttpGetConfigMixin(livenessHttpGetConfig): { probes+: { livenessHttpGetConfig+: livenessHttpGetConfig } },
    // **Note:** This function merges passed data with existing values
    withLivenessMixin(liveness): { probes+: { liveness+: liveness } },
    withReadiness(readiness): { probes+: { readiness: readiness } },
    withReadinessHttpGetConfig(readinessHttpGetConfig): { probes+: { readinessHttpGetConfig: readinessHttpGetConfig } },
    // **Note:** This function merges passed data with existing values
    withReadinessHttpGetConfigMixin(readinessHttpGetConfig): { probes+: { readinessHttpGetConfig+: readinessHttpGetConfig } },
    // **Note:** This function merges passed data with existing values
    withReadinessMixin(readiness): { probes+: { readiness+: readiness } },
  },
  secret: {
    withLabels(labels): { secret+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { secret+: { labels+: labels } },
  },
  // UID/GID 1000 is the default user "chartmuseum" used in the container image starting in v0.8.0 and above. This is required for local persistent storage. If your cluster does not allow this, try setting securityContext: {}
  securityContext: {
    // Default: `true`
    withEnabled(enabled): { securityContext+: { enabled: enabled } },
    // Default: `1000`
    withFsGroup(fsGroup): { securityContext+: { fsGroup: fsGroup } },
  },
  service: {
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // Default: `8080`
    withExternalPort(externalPort): { service+: { externalPort: externalPort } },
    // Default: `"Local"`
    withExternalTrafficPolicy(externalTrafficPolicy): { service+: { externalTrafficPolicy: externalTrafficPolicy } },
    withLabels(labels): { service+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { service+: { labels+: labels } },
    // Uses pre-assigned IP address from cloud provider Only valid if service.type: LoadBalancer
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    // Limits which cidr blocks can connect to service's load balancer Only valid if service.type: LoadBalancer
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Limits which cidr blocks can connect to service's load balancer Only valid if service.type: LoadBalancer
    //
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    withNodePort(nodePort): { service+: { nodePort: nodePort } },
    withServicename(servicename): { service+: { servicename: servicename } },
    // targetPort of the container to use. If a sidecar should handle the requests first, use the named port from the sidecar. See sidecar example from deployment above. Leave empty to use chartmuseum directly.
    withTargetPort(targetPort): { service+: { targetPort: targetPort } },
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Annotations for the Service Account
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Annotations for the Service Account
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Default: `false`
    withCreate(create): { serviceAccount+: { create: create } },
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  serviceMonitor: {
    // Default: `false`
    withEnabled(enabled): { serviceMonitor+: { enabled: enabled } },
    withLabels(labels): { serviceMonitor+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { serviceMonitor+: { labels+: labels } },
    // Default: `"/metrics"`
    withMetricsPath(metricsPath): { serviceMonitor+: { metricsPath: metricsPath } },
  },
  strategy: {
    // Default: `"RollingUpdate"`
    withType(type): { strategy+: { type: type } },
  },
  volumePermissions: {
    image: {
      // Default: `"Always"`
      withPullPolicy(pullPolicy): { volumePermissions+: { image+: { pullPolicy: pullPolicy } } },
      // Default: `"docker.io"`
      withRegistry(registry): { volumePermissions+: { image+: { registry: registry } } },
      // Default: `"bitnami/minideb"`
      withRepository(repository): { volumePermissions+: { image+: { repository: repository } } },
      // Default: `"buster"`
      withTag(tag): { volumePermissions+: { image+: { tag: tag } } },
    },
    withImage(image): { volumePermissions+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { volumePermissions+: { image+: image } },
  },
  withAffinity(affinity): { affinity: affinity },
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  withBearerAuth(bearerAuth): { bearerAuth: bearerAuth },
  // **Note:** This function merges passed data with existing values
  withBearerAuthMixin(bearerAuth): { bearerAuth+: bearerAuth },
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  withDeployment(deployment): { deployment: deployment },
  // **Note:** This function merges passed data with existing values
  withDeploymentMixin(deployment): { deployment+: deployment },
  withEnv(env): { env: env },
  // **Note:** This function merges passed data with existing values
  withEnvMixin(env): { env+: env },
  withExtraArgs(extraArgs): { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] },
  // **Note:** This function appends passed data to existing values
  withExtraArgsMixin(extraArgs): { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] },
  // Adding secrets to tiller is not a great option, so If you want to use an existing secret that contains the json file, you can use the following entries
  withGcp(gcp): { gcp: gcp },
  // Adding secrets to tiller is not a great option, so If you want to use an existing secret that contains the json file, you can use the following entries
  //
  // **Note:** This function merges passed data with existing values
  withGcpMixin(gcp): { gcp+: gcp },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // Ingress for load balancer
  withIngress(ingress): { ingress: ingress },
  // Ingress for load balancer
  //
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withOracle(oracle): { oracle: oracle },
  // **Note:** This function merges passed data with existing values
  withOracleMixin(oracle): { oracle+: oracle },
  withPersistence(persistence): { persistence: persistence },
  // **Note:** This function merges passed data with existing values
  withPersistenceMixin(persistence): { persistence+: persistence },
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // Pod labels
  withPodLabels(podLabels): { podLabels: podLabels },
  // Pod labels
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withProbes(probes): { probes: probes },
  // **Note:** This function merges passed data with existing values
  withProbesMixin(probes): { probes+: probes },
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  withSecret(secret): { secret: secret },
  // **Note:** This function merges passed data with existing values
  withSecretMixin(secret): { secret+: secret },
  // UID/GID 1000 is the default user "chartmuseum" used in the container image starting in v0.8.0 and above. This is required for local persistent storage. If your cluster does not allow this, try setting securityContext: {}
  withSecurityContext(securityContext): { securityContext: securityContext },
  // UID/GID 1000 is the default user "chartmuseum" used in the container image starting in v0.8.0 and above. This is required for local persistent storage. If your cluster does not allow this, try setting securityContext: {}
  //
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withServiceMonitor(serviceMonitor): { serviceMonitor: serviceMonitor },
  // **Note:** This function merges passed data with existing values
  withServiceMonitorMixin(serviceMonitor): { serviceMonitor+: serviceMonitor },
  withStrategy(strategy): { strategy: strategy },
  // **Note:** This function merges passed data with existing values
  withStrategyMixin(strategy): { strategy+: strategy },
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  withVolumePermissions(volumePermissions): { volumePermissions: volumePermissions },
  // **Note:** This function merges passed data with existing values
  withVolumePermissionsMixin(volumePermissions): { volumePermissions+: volumePermissions },
}
