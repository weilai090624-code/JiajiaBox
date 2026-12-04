.class public final Lio/nekohasekai/sagernet/ui/GoogleForceProxy;
.super Ljava/lang/Object;
.source "GoogleForceProxy.java"


# static fields
.field private static final MATCHERS:[Ljava/lang/String;

.field private static final RULE_SET_TAG:Ljava/lang/String; = "geosite:google"

.field private static final SUFFIXES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 46

    .line 38
    const-string v44, "googleblog.com"

    const-string v45, "thinkwithgoogle.com"

    const-string v0, "google.com"

    const-string v1, "google.cn"

    const-string v2, "google.com.hk"

    const-string v3, "google.co.jp"

    const-string v4, "google.com.tw"

    const-string v5, "googleapis.com"

    const-string v6, "googleapis.cn"

    const-string v7, "gstatic.com"

    const-string v8, "gstatic.cn"

    const-string v9, "googleusercontent.com"

    const-string v10, "googlevideo.com"

    const-string v11, "googlezip.net"

    const-string v12, "googleadservices.com"

    const-string v13, "googlesyndication.com"

    const-string v14, "googletagservices.com"

    const-string v15, "google-analytics.com"

    const-string v16, "googletagmanager.com"

    const-string v17, "app-measurement.com"

    const-string v18, "googlecommerce.com"

    const-string v19, "googlehosted.com"

    const-string v20, "googlesource.com"

    const-string v21, "google.dev"

    const-string v22, "google.org"

    const-string v23, "g.co"

    const-string v24, "goo.gl"

    const-string v25, "gmail.com"

    const-string v26, "googlemail.com"

    const-string v27, "ggpht.com"

    const-string v28, "gvt1.com"

    const-string v29, "gvt2.com"

    const-string v30, "gvt3.com"

    const-string v31, "youtube.com"

    const-string v32, "youtu.be"

    const-string v33, "youtube-nocookie.com"

    const-string v34, "ytimg.com"

    const-string v35, "doubleclick.net"

    const-string v36, "android.com"

    const-string v37, "withgoogle.com"

    const-string v38, "recaptcha.net"

    const-string v39, "gmodules.com"

    const-string v40, "firebaseio.com"

    const-string v41, "firebaseapp.com"

    const-string v42, "crashlytics.com"

    const-string v43, "1e100.net"

    filled-new-array/range {v0 .. v45}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/nekohasekai/sagernet/ui/GoogleForceProxy;->SUFFIXES:[Ljava/lang/String;

    .line 56
    const-string v15, "geosite"

    const-string v16, "query_type"

    const-string v1, "domain"

    const-string v2, "domain_suffix"

    const-string v3, "domain_keyword"

    const-string v4, "domain_regex"

    const-string v5, "ip_cidr"

    const-string v6, "rule_set"

    const-string v7, "package_name"

    const-string v8, "process_name"

    const-string v9, "port"

    const-string v10, "port_range"

    const-string v11, "protocol"

    const-string v12, "network"

    const-string v13, "source_ip_cidr"

    const-string v14, "geoip"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/nekohasekai/sagernet/ui/GoogleForceProxy;->MATCHERS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Ljava/lang/String;)Ljava/lang/String;
    .registers 21

    .line 142
    move-object/from16 v1, p0

    const-string v0, "server"

    const-string v2, "outbound"

    const-string v3, "domain_suffix"

    const-string v4, "rule_set"

    const-string v5, "route"

    const-string v6, "rules"

    :try_start_e
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 143
    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    .line 144
    if-nez v8, :cond_1a

    return-object v1

    .line 145
    :cond_1a
    invoke-virtual {v8, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 146
    if-nez v9, :cond_21

    return-object v1

    .line 148
    :cond_21
    const-string v10, "outbounds"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_27} :catch_219

    .line 149
    nop

    .line 150
    const-string v11, "proxy"

    const-string v12, "tag"

    if-eqz v10, :cond_4c

    .line 151
    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_31
    :try_start_31
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v15, v13, :cond_4e

    .line 152
    invoke-virtual {v10, v15}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 153
    if-eqz v13, :cond_49

    invoke-virtual {v13, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_49

    const/16 v16, 0x1

    .line 151
    :cond_49
    add-int/lit8 v15, v15, 0x1

    goto :goto_31

    .line 150
    :cond_4c
    const/16 v16, 0x0

    .line 156
    :cond_4e
    if-nez v16, :cond_56

    .line 157
    const-string v0, "Google force-proxy skipped: no proxy outbound"

    invoke-static {v0}, Lio/nekohasekai/sagernet/ui/GoogleForceProxy;->record(Ljava/lang/String;)V

    .line 158
    return-object v1

    .line 163
    :cond_56
    nop

    .line 164
    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 165
    if-nez v10, :cond_62

    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10}, Lorg/json/JSONArray;-><init>()V

    .line 166
    :cond_62
    const/4 v13, 0x0

    const/4 v15, 0x0

    :goto_64
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v14
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_68} :catch_219

    const-string v1, "geosite:google"

    if-ge v13, v14, :cond_82

    .line 167
    :try_start_6c
    invoke-virtual {v10, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 168
    if-eqz v14, :cond_7d

    invoke-virtual {v14, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7d

    const/4 v15, 0x1

    .line 166
    :cond_7d
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, p0

    goto :goto_64

    .line 170
    :cond_82
    if-nez v15, :cond_a6

    .line 171
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    .line 172
    const-string v14, "type"

    const-string v15, "local"

    invoke-virtual {v13, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 173
    const-string v14, "format"

    const-string v15, "binary"

    invoke-virtual {v13, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 174
    const-string v14, "path"

    invoke-virtual {v13, v14, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 175
    invoke-virtual {v13, v12, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 176
    invoke-virtual {v10, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 177
    invoke-virtual {v8, v4, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 178
    const/4 v15, 0x1

    .line 181
    :cond_a6
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 182
    const/4 v4, 0x0

    :goto_ac
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v4, v10, :cond_d9

    .line 183
    invoke-virtual {v9, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 184
    if-nez v10, :cond_c0

    .line 185
    invoke-virtual {v9, v4}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v1, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 186
    goto :goto_d6

    .line 188
    :cond_c0
    invoke-static {v10}, Lio/nekohasekai/sagernet/ui/GoogleForceProxy;->isDirect(Lorg/json/JSONObject;)Z

    move-result v13

    if-eqz v13, :cond_d3

    invoke-static {v10}, Lio/nekohasekai/sagernet/ui/GoogleForceProxy;->stripGoogle(Lorg/json/JSONObject;)Z

    move-result v13

    if-eqz v13, :cond_d3

    invoke-static {v10}, Lio/nekohasekai/sagernet/ui/GoogleForceProxy;->hasMatcher(Lorg/json/JSONObject;)Z

    move-result v13

    if-nez v13, :cond_d3

    goto :goto_d6

    .line 189
    :cond_d3
    invoke-virtual {v1, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 182
    :goto_d6
    add-int/lit8 v4, v4, 0x1

    goto :goto_ac

    .line 193
    :cond_d9
    nop

    .line 194
    const/4 v4, 0x0

    :goto_db
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v9
    :try_end_df
    .catch Ljava/lang/Exception; {:try_start_6c .. :try_end_df} :catch_219

    const-string v10, "action"

    if-ge v4, v9, :cond_133

    .line 195
    :try_start_e3
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 196
    if-nez v9, :cond_ed

    move-object/from16 v17, v0

    const/4 v9, 0x1

    goto :goto_12e

    .line 197
    :cond_ed
    const-string v13, "hijack-dns"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_ff

    .line 198
    const/4 v9, 0x1

    add-int/2addr v4, v9

    .line 199
    move-object/from16 v17, v0

    const/4 v9, 0x1

    goto :goto_137

    .line 201
    :cond_ff
    const-string v13, "port"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 202
    if-eqz v9, :cond_12b

    .line 203
    nop

    .line 204
    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_10a
    move-object/from16 v17, v0

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v14, v0, :cond_124

    .line 205
    invoke-virtual {v9, v14}, Lorg/json/JSONArray;->optInt(I)I

    move-result v0

    move-object/from16 v18, v9

    const/16 v9, 0x35

    if-ne v0, v9, :cond_11d

    const/4 v13, 0x1

    .line 204
    :cond_11d
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, v17

    move-object/from16 v9, v18

    goto :goto_10a

    .line 207
    :cond_124
    if-eqz v13, :cond_129

    .line 208
    const/4 v9, 0x1

    add-int/2addr v4, v9

    .line 209
    goto :goto_137

    .line 207
    :cond_129
    const/4 v9, 0x1

    goto :goto_12e

    .line 202
    :cond_12b
    move-object/from16 v17, v0

    const/4 v9, 0x1

    .line 194
    :goto_12e
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, v17

    goto :goto_db

    :cond_133
    move-object/from16 v17, v0

    const/4 v9, 0x1

    const/4 v4, 0x0

    .line 214
    :goto_137
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 215
    new-instance v13, Lorg/json/JSONArray;

    invoke-direct {v13}, Lorg/json/JSONArray;-><init>()V

    .line 216
    sget-object v14, Lio/nekohasekai/sagernet/ui/GoogleForceProxy;->SUFFIXES:[Ljava/lang/String;

    array-length v9, v14

    move-object/from16 v18, v12

    const/4 v12, 0x0

    :goto_147
    if-ge v12, v9, :cond_155

    move/from16 v19, v9

    aget-object v9, v14, v12

    invoke-virtual {v13, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v12, v12, 0x1

    move/from16 v9, v19

    goto :goto_147

    .line 217
    :cond_155
    invoke-virtual {v0, v3, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 218
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 219
    invoke-virtual {v0, v10, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 221
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 222
    const/4 v9, 0x0

    :goto_164
    if-ge v9, v4, :cond_170

    invoke-virtual {v1, v9}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v5, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v9, v9, 0x1

    goto :goto_164

    .line 223
    :cond_170
    if-eqz v15, :cond_179

    invoke-static {v2}, Lio/nekohasekai/sagernet/ui/GoogleForceProxy;->setRule(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v5, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 224
    :cond_179
    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 225
    nop

    :goto_17d
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v4, v0, :cond_18d

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v4, v4, 0x1

    goto :goto_17d

    .line 226
    :cond_18d
    invoke-virtual {v8, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 229
    const-string v0, "dns"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 230
    if-eqz v0, :cond_214

    .line 231
    const-string v1, "servers"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1
    :try_end_19e
    .catch Ljava/lang/Exception; {:try_start_e3 .. :try_end_19e} :catch_219

    .line 232
    nop

    .line 233
    const-string v2, "dns-fake"

    if-eqz v1, :cond_1c6

    .line 234
    const/4 v4, 0x0

    const/4 v9, 0x0

    :goto_1a5
    :try_start_1a5
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_1c7

    .line 235
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 236
    if-eqz v5, :cond_1bf

    move-object/from16 v8, v18

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1c1

    const/4 v9, 0x1

    goto :goto_1c1

    :cond_1bf
    move-object/from16 v8, v18

    .line 234
    :cond_1c1
    :goto_1c1
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v18, v8

    goto :goto_1a5

    .line 233
    :cond_1c6
    const/4 v9, 0x0

    .line 239
    :cond_1c7
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 240
    if-eqz v9, :cond_214

    if-eqz v1, :cond_214

    .line 241
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 242
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 243
    sget-object v8, Lio/nekohasekai/sagernet/ui/GoogleForceProxy;->SUFFIXES:[Ljava/lang/String;

    array-length v9, v8

    const/4 v10, 0x0

    :goto_1dd
    if-ge v10, v9, :cond_1e7

    aget-object v11, v8, v10

    invoke-virtual {v5, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v10, v10, 0x1

    goto :goto_1dd

    .line 244
    :cond_1e7
    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 245
    move-object/from16 v3, v17

    invoke-virtual {v4, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 246
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 247
    if-eqz v15, :cond_1fd

    invoke-static {v3}, Lio/nekohasekai/sagernet/ui/GoogleForceProxy;->setRule(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 248
    :cond_1fd
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 249
    const/4 v13, 0x0

    :goto_201
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v13, v3, :cond_211

    invoke-virtual {v1, v13}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v13, v13, 0x1

    goto :goto_201

    .line 250
    :cond_211
    invoke-virtual {v0, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 254
    :cond_214
    invoke-virtual {v7}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_218
    .catch Ljava/lang/Exception; {:try_start_1a5 .. :try_end_218} :catch_219

    return-object v0

    .line 255
    :catch_219
    move-exception v0

    .line 256
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Google force-proxy skipped: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/nekohasekai/sagernet/ui/GoogleForceProxy;->record(Ljava/lang/String;)V

    .line 257
    return-object p0
.end method

.method private static asArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 6

    .line 80
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 81
    if-eqz v0, :cond_7

    return-object v0

    .line 82
    :cond_7
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 83
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_15

    const/4 p0, 0x0

    return-object p0

    .line 84
    :cond_15
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 85
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_22
    if-ge v1, v0, :cond_36

    aget-object v2, p0, v1

    .line 86
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 87
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_33

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 85
    :cond_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 89
    :cond_36
    return-object p1
.end method

.method private static hasMatcher(Lorg/json/JSONObject;)Z
    .registers 6

    .line 134
    sget-object v0, Lio/nekohasekai/sagernet/ui/GoogleForceProxy;->MATCHERS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_14

    aget-object v4, v0, v3

    .line 135
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_11

    const/4 p0, 0x1

    return p0

    .line 134
    :cond_11
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 137
    :cond_14
    return v2
.end method

.method private static isDirect(Lorg/json/JSONObject;)Z
    .registers 2

    .line 74
    const-string v0, "outbound"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 75
    const-string v0, "direct"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    const-string v0, "bypass"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_17

    goto :goto_19

    :cond_17
    const/4 p0, 0x0

    goto :goto_1a

    :cond_19
    :goto_19
    const/4 p0, 0x1

    :goto_1a
    return p0
.end method

.method private static isGoogle(Ljava/lang/String;)Z
    .registers 8

    .line 64
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 65
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 66
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    return v0

    .line 67
    :cond_13
    sget-object v1, Lio/nekohasekai/sagernet/ui/GoogleForceProxy;->SUFFIXES:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_17
    if-ge v3, v2, :cond_40

    aget-object v4, v1, v3

    .line 68
    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3e

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3b

    goto :goto_3e

    .line 67
    :cond_3b
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 68
    :cond_3e
    :goto_3e
    const/4 p0, 0x1

    return p0

    .line 70
    :cond_40
    return v0
.end method

.method private static record(Ljava/lang/String;)V
    .registers 5

    .line 263
    :try_start_0
    const-string v0, "GoogleRoute"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    const-string v0, "io.nekohasekai.sagernet.ktx.UtilsKt"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getApp"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 265
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 266
    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    .line 267
    new-instance v1, Ljava/io/File;

    const-string v2, "diagnostic-recording"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2f

    return-void

    .line 268
    :cond_2f
    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/io/File;

    const-string v3, "diagnostic.log"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {v1, v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_3c
    .catchall {:try_start_0 .. :try_end_3c} :catchall_74

    .line 270
    :try_start_3c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " [GoogleRoute] "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_66
    .catchall {:try_start_3c .. :try_end_66} :catchall_6a

    .line 271
    :try_start_66
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_74

    .line 273
    goto :goto_75

    .line 268
    :catchall_6a
    move-exception p0

    :try_start_6b
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_6e
    .catchall {:try_start_6b .. :try_end_6e} :catchall_6f

    goto :goto_73

    :catchall_6f
    move-exception v0

    :try_start_70
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_73
    throw p0
    :try_end_74
    .catchall {:try_start_70 .. :try_end_74} :catchall_74

    .line 272
    :catchall_74
    move-exception p0

    .line 274
    :goto_75
    return-void
.end method

.method private static setRule(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 120
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 121
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 122
    const-string v2, "geosite:google"

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 123
    const-string v2, "rule_set"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 124
    const-string v1, "server"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_22

    .line 125
    const-string p0, "dns-fake"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_30

    .line 127
    :cond_22
    const-string p0, "outbound"

    const-string v1, "proxy"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 128
    const-string p0, "action"

    const-string v1, "route"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 130
    :goto_30
    return-object v0
.end method

.method private static stripGoogle(Lorg/json/JSONObject;)Z
    .registers 11

    .line 94
    nop

    .line 95
    const-string v0, "domain"

    const-string v1, "domain_suffix"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_c
    const/4 v4, 0x2

    if-ge v2, v4, :cond_4a

    aget-object v4, v0, v2

    .line 96
    invoke-static {p0, v4}, Lio/nekohasekai/sagernet/ui/GoogleForceProxy;->asArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 97
    if-nez v5, :cond_18

    goto :goto_47

    .line 98
    :cond_18
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    .line 99
    const/4 v7, 0x0

    :goto_1e
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_36

    .line 100
    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v8

    .line 101
    invoke-static {v8}, Lio/nekohasekai/sagernet/ui/GoogleForceProxy;->isGoogle(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_30

    .line 102
    const/4 v3, 0x1

    goto :goto_33

    .line 104
    :cond_30
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 99
    :goto_33
    add-int/lit8 v7, v7, 0x1

    goto :goto_1e

    .line 107
    :cond_36
    if-eqz v3, :cond_47

    .line 109
    :try_start_38
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-nez v5, :cond_42

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_45

    .line 110
    :cond_42
    invoke-virtual {p0, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_45} :catch_46

    .line 112
    :goto_45
    goto :goto_47

    .line 111
    :catch_46
    move-exception v4

    .line 95
    :cond_47
    :goto_47
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 115
    :cond_4a
    return v3
.end method
