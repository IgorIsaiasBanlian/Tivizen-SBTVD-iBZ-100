.class Lcom/mediagram/demuxplayer/MgGLYUVShader;
.super Ljava/lang/Object;
.source "MgGLYUVShader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;
    }
.end annotation


# instance fields
.field final FLOAT_SIZE_BYTES:I

.field private final mFragmentShader:Ljava/lang/String;

.field private final mFragmentShaderEx:Ljava/lang/String;

.field private final mFragmentShaderEx2:Ljava/lang/String;

.field private mProgram:I

.field private mTexCoord:Ljava/nio/FloatBuffer;

.field private mTextures:[I

.field private mUniforms:[I

.field private mVertexCoord:Ljava/nio/FloatBuffer;

.field private final mVertexShader:Ljava/lang/String;

.field private final mVertexShaderEx:Ljava/lang/String;

.field private final mVertexShaderEx2:Ljava/lang/String;

.field final textureCoord:[F

.field final vertexCoord:[F

.field private viewportH:I

.field private viewportW:I

.field private viewportX:I

.field private viewportY:I


# direct methods
.method protected constructor <init>()V
    .locals 4

    .prologue
    const/16 v2, 0x8

    const/4 v1, 0x4

    .line 383
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput v1, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->FLOAT_SIZE_BYTES:I

    .line 20
    new-array v0, v2, [F

    fill-array-data v0, :array_0

    .line 22
    iput-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->vertexCoord:[F

    .line 24
    new-array v0, v2, [F

    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->textureCoord:[F

    .line 25
    const-string v0, "attribute vec4 position;\nattribute vec4 texCoord;\nvarying vec2 texCoordVarying;\n\nvoid main()\n{\n\tgl_Position = position;\n\ttexCoordVarying.x = texCoord.x;\n\ttexCoordVarying.y = texCoord.y;\n}\n"

    iput-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mVertexShader:Ljava/lang/String;

    .line 35
    const-string v0, "uniform mediump vec2 TexSize;\nattribute vec4 position;\nattribute vec4 texCoord;\nvarying vec2 texCoordPrev, texCoordCurr, texCoordNext;\n\nvoid main()\n{\n  float dy;\n\t gl_Position = position;\n  dy=1.0/TexSize.y;\n  texCoordCurr.x = texCoord.x;\n  texCoordCurr.y = texCoord.y;\n  texCoordPrev.x = texCoordCurr.x;\n  texCoordPrev.y = texCoordCurr.y-dy;\n  texCoordNext.x = texCoordCurr.x;\n  texCoordNext.y = texCoordCurr.y+dy;\n}\n"

    iput-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mVertexShaderEx:Ljava/lang/String;

    .line 52
    const-string v0, "uniform mediump vec2 TexSize;\nattribute vec4 position;\nattribute vec4 texCoord;\nvarying vec2 texCoordCurr, texCoordNext;\n\nvoid main()\n{\n  float dy;\n\t gl_Position = position;\n  dy=1.0/TexSize.y;\n  texCoordCurr.x = texCoord.x;\n  texCoordCurr.y = texCoord.y;\n  texCoordNext.x = texCoordCurr.x;\n  texCoordNext.y = texCoordCurr.y+dy;\n}\n"

    iput-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mVertexShaderEx2:Ljava/lang/String;

    .line 68
    const-string v0, "varying mediump vec2 texCoordVarying;\nuniform sampler2D Ytex, Utex, Vtex;\n\nvoid main(void) {\n  mediump float y,u,v;\n\n  y=1.1643836*(texture2D(Ytex,texCoordVarying).r-0.062745);\n  u=texture2D(Utex,texCoordVarying).r-0.5;\n  v=texture2D(Vtex,texCoordVarying).r-0.5;\n\n  gl_FragColor=vec4(y+1.7927411*v,y-0.2132486*u-0.5329093*v,y+2.1124018*u,1.0);\n}\n"

    iput-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mFragmentShader:Ljava/lang/String;

    .line 80
    const-string v0, "varying mediump vec2 texCoordPrev, texCoordCurr, texCoordNext;\nuniform sampler2D Ytex, Utex, Vtex;\n\nvoid main(void) {\n  mediump float y,u,v;\n\n  y=texture2D(Ytex,texCoordPrev).r*0.25+texture2D(Ytex,texCoordCurr).r*0.5+texture2D(Ytex,texCoordNext).r*0.25;\n  y=1.1643836*(y-0.062745);\n  u=texture2D(Utex,texCoordPrev).r*0.25+texture2D(Utex,texCoordCurr).r*0.5+texture2D(Utex,texCoordNext).r*0.25 - 0.5;\n  v=texture2D(Vtex,texCoordPrev).r*0.25+texture2D(Vtex,texCoordCurr).r*0.5+texture2D(Vtex,texCoordNext).r*0.25 - 0.5;\n\n  gl_FragColor=vec4(y+1.7927411*v,y-0.2132486*u-0.5329093*v,y+2.1124018*u,1.0);\n}\n"

    iput-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mFragmentShaderEx:Ljava/lang/String;

    .line 93
    const-string v0, "varying mediump vec2 texCoordCurr, texCoordNext;\nuniform sampler2D Ytex, Utex, Vtex;\n\nvoid main(void) {\n  mediump float y,u,v;\n\n  y=texture2D(Ytex,texCoordCurr).r*0.5+texture2D(Ytex,texCoordNext).r*0.5;\n  y=1.1643836*(y-0.062745);\n  u=texture2D(Utex,texCoordCurr).r*0.5+texture2D(Utex,texCoordNext).r*0.5 - 0.5;\n  v=texture2D(Vtex,texCoordCurr).r*0.5+texture2D(Vtex,texCoordNext).r*0.5 - 0.5;\n\n  gl_FragColor=vec4(y+1.7927411*v,y-0.2132486*u-0.5329093*v,y+2.1124018*u,1.0);\n}\n"

    iput-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mFragmentShaderEx2:Ljava/lang/String;

    .line 110
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mUniforms:[I

    .line 111
    const/4 v0, 0x3

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mTextures:[I

    .line 384
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 385
    const-string v0, "DemuxPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Thread "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 386
    const-string v2, ", MgGLYUVShader"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 385
    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 387
    :cond_0
    return-void

    .line 20
    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    .line 24
    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private bindComponent(IIILjava/nio/ByteBuffer;)V
    .locals 5
    .param p1, "texture_X"    # I
    .param p2, "width"    # I
    .param p3, "height"    # I
    .param p4, "buf"    # Ljava/nio/ByteBuffer;

    .prologue
    const v4, 0x812f

    const/16 v3, 0x2601

    const/16 v2, 0xde1

    .line 305
    iget-object v1, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mTextures:[I

    aget v0, v1, p1

    .line 306
    .local v0, "targetTexture":I
    const v1, 0x84c0

    add-int/2addr v1, p1

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 307
    iget-object v1, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mUniforms:[I

    aget v1, v1, p1

    invoke-static {v1, p1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 308
    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 309
    const/16 v1, 0x2800

    invoke-static {v2, v1, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 310
    const/16 v1, 0x2801

    invoke-static {v2, v1, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 311
    const/16 v1, 0x2802

    invoke-static {v2, v1, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 312
    const/16 v1, 0x2803

    invoke-static {v2, v1, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 314
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDisableNDKtexImage2D:Z

    if-nez v1, :cond_0

    .line 315
    invoke-virtual {p0, p1}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->NDKtexImage2D(I)V

    .line 316
    :cond_0
    return-void
.end method

.method private checkGlError(Ljava/lang/String;)V
    .locals 6
    .param p1, "op"    # Ljava/lang/String;

    .prologue
    .line 193
    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result v0

    .local v0, "error":I
    if-eqz v0, :cond_0

    .line 194
    const-string v1, "DemuxPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Thread "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 195
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": glError "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 194
    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, ": glError "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 198
    :cond_0
    return-void
.end method

.method private compileShader(ILjava/lang/String;)I
    .locals 6
    .param p1, "shaderType"    # I
    .param p2, "source"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 117
    invoke-static {p1}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result v1

    .line 118
    .local v1, "shader":I
    if-eqz v1, :cond_1

    .line 119
    invoke-static {v1, p2}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 120
    invoke-static {v1}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 121
    const/4 v2, 0x1

    new-array v0, v2, [I

    .line 122
    .local v0, "compiled":[I
    const v2, 0x8b81

    invoke-static {v1, v2, v0, v3}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 123
    aget v2, v0, v3

    if-nez v2, :cond_0

    .line 124
    const-string v2, "DemuxPlayer"

    .line 125
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Thread "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 126
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 127
    const-string v4, "MgGLYUVShader.compileShader() : Could not compile shader "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 128
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 125
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 124
    invoke-static {v2, v3}, Lcom/mediagram/demuxplayer/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    const-string v2, "DemuxPlayer"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Thread "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 130
    invoke-static {v1}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 129
    invoke-static {v2, v3}, Lcom/mediagram/demuxplayer/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 132
    const/4 v1, 0x0

    .line 136
    .end local v0    # "compiled":[I
    :cond_0
    :goto_0
    return v1

    .line 135
    :cond_1
    const-string v2, "compileShader"

    invoke-direct {p0, v2}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->throwGlError(Ljava/lang/String;)V

    goto :goto_0
.end method

.method private createShader(Ljava/lang/String;Ljava/lang/String;)I
    .locals 5
    .param p1, "vertexSource"    # Ljava/lang/String;
    .param p2, "fragmentSource"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 154
    const v4, 0x8b31

    invoke-direct {p0, v4, p1}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->compileShader(ILjava/lang/String;)I

    move-result v2

    .line 155
    .local v2, "vertexShader":I
    if-nez v2, :cond_1

    move v1, v3

    .line 182
    :cond_0
    :goto_0
    return v1

    .line 158
    :cond_1
    const v4, 0x8b30

    invoke-direct {p0, v4, p2}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->compileShader(ILjava/lang/String;)I

    move-result v0

    .line 159
    .local v0, "pixelShader":I
    if-nez v0, :cond_2

    move v1, v3

    .line 160
    goto :goto_0

    .line 162
    :cond_2
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v1

    .line 163
    .local v1, "program":I
    if-eqz v1, :cond_3

    .line 164
    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 165
    const-string v4, "glAttachShader"

    invoke-direct {p0, v4}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->checkGlError(Ljava/lang/String;)V

    .line 166
    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 167
    const-string v4, "glAttachShader"

    invoke-direct {p0, v4}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->checkGlError(Ljava/lang/String;)V

    .line 169
    const-string v4, "position"

    invoke-static {v1, v3, v4}, Landroid/opengl/GLES20;->glBindAttribLocation(IILjava/lang/String;)V

    .line 170
    const-string v3, "position"

    invoke-direct {p0, v3}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->checkGlError(Ljava/lang/String;)V

    .line 171
    const/4 v3, 0x1

    const-string v4, "texCoord"

    invoke-static {v1, v3, v4}, Landroid/opengl/GLES20;->glBindAttribLocation(IILjava/lang/String;)V

    .line 172
    const-string v3, "texCoord"

    invoke-direct {p0, v3}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->checkGlError(Ljava/lang/String;)V

    .line 174
    invoke-direct {p0, v1}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->linkProgram(I)Z

    move-result v3

    if-nez v3, :cond_0

    .line 175
    invoke-static {v2}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 176
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 177
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 178
    const/4 v1, 0x0

    .line 180
    goto :goto_0

    .line 181
    :cond_3
    const-string v3, "glCreateProgram"

    invoke-direct {p0, v3}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->throwGlError(Ljava/lang/String;)V

    goto :goto_0
.end method

.method private createShader()V
    .locals 8

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/16 v3, 0xde1

    .line 203
    sget v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->deinterlace:I

    if-ne v0, v6, :cond_0

    .line 204
    const-string v0, "uniform mediump vec2 TexSize;\nattribute vec4 position;\nattribute vec4 texCoord;\nvarying vec2 texCoordCurr, texCoordNext;\n\nvoid main()\n{\n  float dy;\n\t gl_Position = position;\n  dy=1.0/TexSize.y;\n  texCoordCurr.x = texCoord.x;\n  texCoordCurr.y = texCoord.y;\n  texCoordNext.x = texCoordCurr.x;\n  texCoordNext.y = texCoordCurr.y+dy;\n}\n"

    const-string v1, "varying mediump vec2 texCoordCurr, texCoordNext;\nuniform sampler2D Ytex, Utex, Vtex;\n\nvoid main(void) {\n  mediump float y,u,v;\n\n  y=texture2D(Ytex,texCoordCurr).r*0.5+texture2D(Ytex,texCoordNext).r*0.5;\n  y=1.1643836*(y-0.062745);\n  u=texture2D(Utex,texCoordCurr).r*0.5+texture2D(Utex,texCoordNext).r*0.5 - 0.5;\n  v=texture2D(Vtex,texCoordCurr).r*0.5+texture2D(Vtex,texCoordNext).r*0.5 - 0.5;\n\n  gl_FragColor=vec4(y+1.7927411*v,y-0.2132486*u-0.5329093*v,y+2.1124018*u,1.0);\n}\n"

    invoke-direct {p0, v0, v1}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->createShader(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mProgram:I

    .line 209
    :goto_0
    iget v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mProgram:I

    if-nez v0, :cond_2

    .line 210
    const-string v0, "DemuxPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Thread "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 211
    const-string v2, ", MgGLYUVShader.createShader() failed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 210
    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    :goto_1
    return-void

    .line 205
    :cond_0
    sget v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->deinterlace:I

    if-ne v0, v5, :cond_1

    .line 206
    const-string v0, "uniform mediump vec2 TexSize;\nattribute vec4 position;\nattribute vec4 texCoord;\nvarying vec2 texCoordPrev, texCoordCurr, texCoordNext;\n\nvoid main()\n{\n  float dy;\n\t gl_Position = position;\n  dy=1.0/TexSize.y;\n  texCoordCurr.x = texCoord.x;\n  texCoordCurr.y = texCoord.y;\n  texCoordPrev.x = texCoordCurr.x;\n  texCoordPrev.y = texCoordCurr.y-dy;\n  texCoordNext.x = texCoordCurr.x;\n  texCoordNext.y = texCoordCurr.y+dy;\n}\n"

    const-string v1, "varying mediump vec2 texCoordPrev, texCoordCurr, texCoordNext;\nuniform sampler2D Ytex, Utex, Vtex;\n\nvoid main(void) {\n  mediump float y,u,v;\n\n  y=texture2D(Ytex,texCoordPrev).r*0.25+texture2D(Ytex,texCoordCurr).r*0.5+texture2D(Ytex,texCoordNext).r*0.25;\n  y=1.1643836*(y-0.062745);\n  u=texture2D(Utex,texCoordPrev).r*0.25+texture2D(Utex,texCoordCurr).r*0.5+texture2D(Utex,texCoordNext).r*0.25 - 0.5;\n  v=texture2D(Vtex,texCoordPrev).r*0.25+texture2D(Vtex,texCoordCurr).r*0.5+texture2D(Vtex,texCoordNext).r*0.25 - 0.5;\n\n  gl_FragColor=vec4(y+1.7927411*v,y-0.2132486*u-0.5329093*v,y+2.1124018*u,1.0);\n}\n"

    invoke-direct {p0, v0, v1}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->createShader(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mProgram:I

    goto :goto_0

    .line 208
    :cond_1
    const-string v0, "attribute vec4 position;\nattribute vec4 texCoord;\nvarying vec2 texCoordVarying;\n\nvoid main()\n{\n\tgl_Position = position;\n\ttexCoordVarying.x = texCoord.x;\n\ttexCoordVarying.y = texCoord.y;\n}\n"

    const-string v1, "varying mediump vec2 texCoordVarying;\nuniform sampler2D Ytex, Utex, Vtex;\n\nvoid main(void) {\n  mediump float y,u,v;\n\n  y=1.1643836*(texture2D(Ytex,texCoordVarying).r-0.062745);\n  u=texture2D(Utex,texCoordVarying).r-0.5;\n  v=texture2D(Vtex,texCoordVarying).r-0.5;\n\n  gl_FragColor=vec4(y+1.7927411*v,y-0.2132486*u-0.5329093*v,y+2.1124018*u,1.0);\n}\n"

    invoke-direct {p0, v0, v1}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->createShader(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mProgram:I

    goto :goto_0

    .line 214
    :cond_2
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mUniforms:[I

    iget v1, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mProgram:I

    const-string v2, "Ytex"

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    aput v1, v0, v4

    .line 215
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mUniforms:[I

    iget v1, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mProgram:I

    const-string v2, "Utex"

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    aput v1, v0, v5

    .line 216
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mUniforms:[I

    iget v1, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mProgram:I

    const-string v2, "Vtex"

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    aput v1, v0, v6

    .line 217
    sget v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->deinterlace:I

    if-eqz v0, :cond_3

    .line 218
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mUniforms:[I

    iget v1, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mProgram:I

    const-string v2, "TexSize"

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    aput v1, v0, v7

    .line 224
    :cond_3
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mTextures:[I

    invoke-static {v7, v0, v4}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 227
    const/16 v0, 0x2801

    const/high16 v1, 0x46180000    # 9728.0f

    .line 226
    invoke-static {v3, v0, v1}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    .line 229
    const/16 v0, 0x2800

    const v1, 0x46180400    # 9729.0f

    .line 228
    invoke-static {v3, v0, v1}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    .line 231
    const/16 v0, 0x2802

    .line 232
    const/16 v1, 0x2901

    .line 231
    invoke-static {v3, v0, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 233
    const/16 v0, 0x2803

    .line 234
    const/16 v1, 0x2901

    .line 233
    invoke-static {v3, v0, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 237
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->vertexCoord:[F

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 238
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 236
    iput-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mVertexCoord:Ljava/nio/FloatBuffer;

    .line 239
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mVertexCoord:Ljava/nio/FloatBuffer;

    iget-object v1, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->vertexCoord:[F

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 242
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->textureCoord:[F

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 243
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 241
    iput-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mTexCoord:Ljava/nio/FloatBuffer;

    .line 244
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mTexCoord:Ljava/nio/FloatBuffer;

    iget-object v1, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->textureCoord:[F

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 246
    invoke-static {v3}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 247
    iget v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    goto/16 :goto_1
.end method

.method private drawFrame(IILjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V
    .locals 8
    .param p1, "videoWidth"    # I
    .param p2, "videoHeight"    # I
    .param p3, "mYBuffer"    # Ljava/nio/ByteBuffer;
    .param p4, "mUBuffer"    # Ljava/nio/ByteBuffer;
    .param p5, "mVBuffer"    # Ljava/nio/ByteBuffer;

    .prologue
    .line 320
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDisableNDKtexImage2D:Z

    if-eqz v0, :cond_1

    .line 321
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 324
    :goto_0
    const/16 v0, 0x4100

    invoke-static {v0}, Landroid/opengl/GLES20;->glClear(I)V

    .line 325
    if-eqz p1, :cond_0

    if-nez p2, :cond_2

    .line 326
    :cond_0
    invoke-static {}, Landroid/opengl/GLES20;->glFlush()V

    .line 362
    :goto_1
    return-void

    .line 323
    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    goto :goto_0

    .line 333
    :cond_2
    sget v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->deinterlace:I

    if-eqz v0, :cond_3

    .line 334
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mUniforms:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    int-to-float v1, p1

    int-to-float v2, p2

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    .line 335
    :cond_3
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->bindComponent(IIILjava/nio/ByteBuffer;)V

    .line 336
    const/4 v0, 0x1

    div-int/lit8 v1, p1, 0x2

    div-int/lit8 v2, p2, 0x2

    invoke-direct {p0, v0, v1, v2, p4}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->bindComponent(IIILjava/nio/ByteBuffer;)V

    .line 337
    const/4 v0, 0x2

    div-int/lit8 v1, p1, 0x2

    div-int/lit8 v2, p2, 0x2

    invoke-direct {p0, v0, v1, v2, p5}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->bindComponent(IIILjava/nio/ByteBuffer;)V

    .line 340
    const/4 v0, 0x0

    .line 343
    const/4 v1, 0x2

    const/16 v2, 0x1406

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 344
    :try_start_0
    iget-object v5, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mVertexCoord:Ljava/nio/FloatBuffer;

    .line 340
    invoke-static/range {v0 .. v5}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 349
    :goto_2
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 350
    const/4 v0, 0x1

    .line 353
    const/4 v1, 0x2

    const/16 v2, 0x1406

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 354
    iget-object v5, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->mTexCoord:Ljava/nio/FloatBuffer;

    .line 350
    invoke-static/range {v0 .. v5}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 355
    const/4 v0, 0x1

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 356
    const/4 v0, 0x5

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 360
    invoke-static {}, Landroid/opengl/GLES20;->glFlush()V

    goto :goto_1

    .line 345
    :catch_0
    move-exception v6

    .line 346
    .local v6, "e":Ljava/lang/Exception;
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "renderYUV:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 347
    .local v7, "s":Ljava/lang/String;
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_2
.end method

.method private linkProgram(I)Z
    .locals 6
    .param p1, "program"    # I

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 139
    invoke-static {p1}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 140
    new-array v0, v2, [I

    .line 141
    .local v0, "linkStatus":[I
    const v3, 0x8b82

    invoke-static {p1, v3, v0, v1}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 142
    aget v3, v0, v1

    if-eq v3, v2, :cond_0

    .line 143
    const-string v2, "DemuxPlayer"

    .line 144
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Thread "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 145
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 146
    const-string v4, "MgGLYUVShader.linkProgram() : Could not link program: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 144
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 143
    invoke-static {v2, v3}, Lcom/mediagram/demuxplayer/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    const-string v2, "DemuxPlayer"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Thread "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 148
    invoke-static {p1}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 147
    invoke-static {v2, v3}, Lcom/mediagram/demuxplayer/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    :goto_0
    return v1

    :cond_0
    move v1, v2

    goto :goto_0
.end method

.method private nearlyEqual(II)Z
    .locals 3
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    const/4 v1, 0x1

    .line 250
    sub-int v0, p1, p2

    .local v0, "d":I
    const/4 v2, -0x1

    if-gt v2, v0, :cond_0

    if-gt v0, v1, :cond_0

    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method private throwGlError(Ljava/lang/String;)V
    .locals 6
    .param p1, "op"    # Ljava/lang/String;

    .prologue
    .line 186
    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result v0

    .local v0, "error":I
    if-eqz v0, :cond_0

    .line 187
    const-string v1, "DemuxPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Thread "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 188
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": glError "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 187
    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    :cond_0
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, ": glError "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private updateViewport(IIIIFF)V
    .locals 1
    .param p1, "videoWidth"    # I
    .param p2, "videoHeight"    # I
    .param p3, "surfaceWidth"    # I
    .param p4, "surfaceHeight"    # I
    .param p5, "aspectH"    # F
    .param p6, "aspectV"    # F

    .prologue
    const/4 v0, 0x0

    .line 259
    invoke-static {v0, v0, p3, p4}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 299
    return-void
.end method


# virtual methods
.method public native NDKlockYUV(Z)V
.end method

.method public native NDKtexImage2D(I)V
.end method

.method protected drawFrame(Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;)V
    .locals 6
    .param p1, "yuv"    # Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;

    .prologue
    .line 397
    if-eqz p1, :cond_0

    .line 398
    invoke-virtual {p1}, Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;->getVideoWidth()I

    move-result v1

    invoke-virtual {p1}, Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;->getVideoHeight()I

    move-result v2

    .line 399
    invoke-virtual {p1}, Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;->getYBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {p1}, Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;->getUBuffer()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {p1}, Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;->getVBuffer()Ljava/nio/ByteBuffer;

    move-result-object v5

    move-object v0, p0

    .line 398
    invoke-direct/range {v0 .. v5}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->drawFrame(IILjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V

    .line 400
    :cond_0
    return-void
.end method

.method protected onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 0
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .prologue
    .line 367
    invoke-direct {p0}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->createShader()V

    .line 368
    return-void
.end method

.method protected resetViewport()V
    .locals 1

    .prologue
    .line 253
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->viewportY:I

    iput v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->viewportX:I

    iput v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->viewportH:I

    iput v0, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader;->viewportW:I

    .line 254
    return-void
.end method

.method protected updateViewport(Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;)V
    .locals 7
    .param p1, "yuv"    # Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;

    .prologue
    .line 390
    if-eqz p1, :cond_0

    .line 391
    invoke-virtual {p1}, Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;->getVideoWidth()I

    move-result v1

    invoke-virtual {p1}, Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;->getVideoHeight()I

    move-result v2

    .line 392
    invoke-virtual {p1}, Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;->getSurfaceWidth()I

    move-result v3

    invoke-virtual {p1}, Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;->getSurfaceHeight()I

    move-result v4

    .line 393
    invoke-virtual {p1}, Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;->getAspectW()F

    move-result v5

    invoke-virtual {p1}, Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;->getAspectH()F

    move-result v6

    move-object v0, p0

    .line 391
    invoke-direct/range {v0 .. v6}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->updateViewport(IIIIFF)V

    .line 394
    :cond_0
    return-void
.end method
