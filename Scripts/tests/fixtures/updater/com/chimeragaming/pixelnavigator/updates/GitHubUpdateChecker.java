package com.chimeragaming.pixelnavigator.updates;

import java.util.List;

/** Update-model signatures checked against the shipped smali by the companion test. */
public final class GitHubUpdateChecker {
    public static final class ApkAsset {
        public final String name, downloadUrl, sha256;
        public final long bytes;
        public ApkAsset(String name,String downloadUrl,long bytes,String sha256) {
            this.name=name;this.downloadUrl=downloadUrl;this.bytes=bytes;this.sha256=sha256;
        }
    }
    public static final class Result {
        public static final class UpdateAvailable {
            private final String version,name,bodyMarkdown,releaseUrl;
            private final ApkAsset apk;
            private List<?> availableApks;
            public UpdateAvailable(String version,String name,String bodyMarkdown,String releaseUrl,ApkAsset apk) {
                this.version=version;this.name=name;this.bodyMarkdown=bodyMarkdown;this.releaseUrl=releaseUrl;this.apk=apk;
            }
            public String getVersion(){return version;}
            public String getName(){return name;}
            public String getBodyMarkdown(){return bodyMarkdown;}
            public String getReleaseUrl(){return releaseUrl;}
            public ApkAsset getApk(){return apk;}
            public List<?> getAvailableApks(){return availableApks;}
            public void setAvailableApks(List<?> value){availableApks=value;}
            public UpdateAvailable copy(String version,String name,String bodyMarkdown,String releaseUrl,ApkAsset apk) {
                return new UpdateAvailable(version,name,bodyMarkdown,releaseUrl,apk);
            }
        }
    }
}
