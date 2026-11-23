; ModuleID = '/opt/libvsync/test/spinlock/rec_seqlock.c'
source_filename = "/opt/libvsync/test/spinlock/rec_seqlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.rec_seqlock_s = type { %struct.seqlock_s, %struct.vatomic32_s, i32 }
%struct.seqlock_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@lock = dso_local global %struct.rec_seqlock_s zeroinitializer, align 4, !dbg !0
@g_cs_x = dso_local global i32 0, align 4, !dbg !49
@g_cs_y = dso_local global i32 0, align 4, !dbg !51
@.str = private unnamed_addr constant [7 x i8] c"a == b\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [42 x i8] c"/opt/libvsync/test/spinlock/rec_seqlock.c\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !29
@.str.2 = private unnamed_addr constant [13 x i8] c"(s % 2) == 0\00", align 1, !dbg !35
@.str.3 = private unnamed_addr constant [7 x i8] c"x == y\00", align 1, !dbg !40
@__PRETTY_FUNCTION__.fini = private unnamed_addr constant [16 x i8] c"void fini(void)\00", align 1, !dbg !42
@.str.4 = private unnamed_addr constant [7 x i8] c"x == 2\00", align 1, !dbg !47
@.str.5 = private unnamed_addr constant [23 x i8] c"this value is reserved\00", align 1, !dbg !53
@.str.6 = private unnamed_addr constant [48 x i8] c"id != (4294967295U) && \22this value is reserved\22\00", align 1, !dbg !59
@.str.7 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/include/vsync/spinlock/rec_seqlock.h\00", align 1, !dbg !64
@__PRETTY_FUNCTION__.rec_seqlock_acquire = private unnamed_addr constant [53 x i8] c"void rec_seqlock_acquire(rec_seqlock_t *, vuint32_t)\00", align 1, !dbg !69
@.str.8 = private unnamed_addr constant [21 x i8] c"(((count)&1U) == 0U)\00", align 1, !dbg !74
@.str.9 = private unnamed_addr constant [47 x i8] c"/opt/libvsync/include/vsync/spinlock/seqlock.h\00", align 1, !dbg !80
@__PRETTY_FUNCTION__._seqlock_await_even = private unnamed_addr constant [44 x i8] c"seqvalue_t _seqlock_await_even(seqlock_t *)\00", align 1, !dbg !85
@.str.10 = private unnamed_addr constant [27 x i8] c"(cur_val & 0x1UL) == 0x1UL\00", align 1, !dbg !90
@__PRETTY_FUNCTION__.seqlock_release = private unnamed_addr constant [34 x i8] c"void seqlock_release(seqlock_t *)\00", align 1, !dbg !95
@.str.11 = private unnamed_addr constant [18 x i8] c"(((sv)&1U) == 0U)\00", align 1, !dbg !100
@__PRETTY_FUNCTION__.seqlock_rend = private unnamed_addr constant [46 x i8] c"vbool_t seqlock_rend(seqlock_t *, seqvalue_t)\00", align 1, !dbg !105

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !133 {
  ret void, !dbg !137
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !138 {
  ret void, !dbg !139
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !140 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !144, !DIExpression(), !145)
  br label %3, !dbg !146

3:                                                ; preds = %1
  br label %4, !dbg !147

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !149
  br label %6, !dbg !149

6:                                                ; preds = %4
  br label %7, !dbg !151

7:                                                ; preds = %6
  br label %8, !dbg !149

8:                                                ; preds = %7
  br label %9, !dbg !147

9:                                                ; preds = %8
  ret void, !dbg !153
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !154 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !155, !DIExpression(), !156)
  br label %3, !dbg !157

3:                                                ; preds = %1
  br label %4, !dbg !158

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !160
  br label %6, !dbg !160

6:                                                ; preds = %4
  br label %7, !dbg !162

7:                                                ; preds = %6
  br label %8, !dbg !160

8:                                                ; preds = %7
  br label %9, !dbg !158

9:                                                ; preds = %8
  ret void, !dbg !164
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !165 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !166, !DIExpression(), !167)
  br label %3, !dbg !168

3:                                                ; preds = %1
  br label %4, !dbg !169

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !171
  br label %6, !dbg !171

6:                                                ; preds = %4
  br label %7, !dbg !173

7:                                                ; preds = %6
  br label %8, !dbg !171

8:                                                ; preds = %7
  br label %9, !dbg !169

9:                                                ; preds = %8
  ret void, !dbg !175
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !176 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !177, !DIExpression(), !178)
  br label %3, !dbg !179

3:                                                ; preds = %1
  br label %4, !dbg !180

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !182
  br label %6, !dbg !182

6:                                                ; preds = %4
  br label %7, !dbg !184

7:                                                ; preds = %6
  br label %8, !dbg !182

8:                                                ; preds = %7
  br label %9, !dbg !180

9:                                                ; preds = %8
  ret void, !dbg !186
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !187 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !191, !DIExpression(), !198)
  call void @init(), !dbg !199
    #dbg_declare(ptr %3, !200, !DIExpression(), !202)
  store i32 0, ptr %3, align 4, !dbg !202
  br label %6, !dbg !203

6:                                                ; preds = %15, %0
  %7 = load i32, ptr %3, align 4, !dbg !204
  %8 = icmp ult i32 %7, 2, !dbg !206
  br i1 %8, label %9, label %18, !dbg !207

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4, !dbg !208
  %11 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %10, !dbg !210
  %12 = load i32, ptr %3, align 4, !dbg !211
  %13 = inttoptr i32 %12 to ptr, !dbg !212
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #4, !dbg !213
  br label %15, !dbg !214

15:                                               ; preds = %9
  %16 = load i32, ptr %3, align 4, !dbg !215
  %17 = add i32 %16, 1, !dbg !215
  store i32 %17, ptr %3, align 4, !dbg !215
  br label %6, !dbg !216, !llvm.loop !217

18:                                               ; preds = %6
    #dbg_declare(ptr %4, !220, !DIExpression(), !222)
  store i32 2, ptr %4, align 4, !dbg !222
  br label %19, !dbg !223

19:                                               ; preds = %28, %18
  %20 = load i32, ptr %4, align 4, !dbg !224
  %21 = icmp ult i32 %20, 4, !dbg !226
  br i1 %21, label %22, label %31, !dbg !227

22:                                               ; preds = %19
  %23 = load i32, ptr %4, align 4, !dbg !228
  %24 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %23, !dbg !230
  %25 = load i32, ptr %4, align 4, !dbg !231
  %26 = inttoptr i32 %25 to ptr, !dbg !232
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #4, !dbg !233
  br label %28, !dbg !234

28:                                               ; preds = %22
  %29 = load i32, ptr %4, align 4, !dbg !235
  %30 = add i32 %29, 1, !dbg !235
  store i32 %30, ptr %4, align 4, !dbg !235
  br label %19, !dbg !236, !llvm.loop !237

31:                                               ; preds = %19
  call void @post(), !dbg !239
    #dbg_declare(ptr %5, !240, !DIExpression(), !242)
  store i32 0, ptr %5, align 4, !dbg !242
  br label %32, !dbg !243

32:                                               ; preds = %40, %31
  %33 = load i32, ptr %5, align 4, !dbg !244
  %34 = icmp ult i32 %33, 4, !dbg !246
  br i1 %34, label %35, label %43, !dbg !247

35:                                               ; preds = %32
  %36 = load i32, ptr %5, align 4, !dbg !248
  %37 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %36, !dbg !250
  %38 = load i32, ptr %37, align 4, !dbg !250
  %39 = call i32 @pthread_join(i32 noundef %38, ptr noundef null), !dbg !251
  br label %40, !dbg !252

40:                                               ; preds = %35
  %41 = load i32, ptr %5, align 4, !dbg !253
  %42 = add i32 %41, 1, !dbg !253
  store i32 %42, ptr %5, align 4, !dbg !253
  br label %32, !dbg !254, !llvm.loop !255

43:                                               ; preds = %32
  call void @check(), !dbg !257
  call void @fini(), !dbg !258
  ret i32 0, !dbg !259
}

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !260 {
  call void @rec_seqlock_init(ptr noundef @lock), !dbg !261
  ret void, !dbg !262
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal ptr @writer(ptr noundef %0) #0 !dbg !263 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !266, !DIExpression(), !267)
    #dbg_declare(ptr %3, !268, !DIExpression(), !269)
  %4 = load ptr, ptr %2, align 4, !dbg !270
  %5 = ptrtoint ptr %4 to i32, !dbg !271
  store i32 %5, ptr %3, align 4, !dbg !269
  %6 = load i32, ptr %3, align 4, !dbg !272
  call void @writer_acquire(i32 noundef %6), !dbg !273
  %7 = load i32, ptr %3, align 4, !dbg !274
  call void @writer_cs(i32 noundef %7), !dbg !275
  %8 = load i32, ptr %3, align 4, !dbg !276
  call void @writer_release(i32 noundef %8), !dbg !277
  ret ptr null, !dbg !278
}

; Function Attrs: noinline nounwind optnone
define internal ptr @reader(ptr noundef %0) #0 !dbg !279 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !280, !DIExpression(), !281)
    #dbg_declare(ptr %3, !282, !DIExpression(), !283)
  %4 = load ptr, ptr %2, align 4, !dbg !284
  %5 = ptrtoint ptr %4 to i32, !dbg !285
  store i32 %5, ptr %3, align 4, !dbg !283
  %6 = load i32, ptr %3, align 4, !dbg !286
  call void @reader_acquire(i32 noundef %6), !dbg !287
  %7 = load i32, ptr %3, align 4, !dbg !288
  call void @reader_cs(i32 noundef %7), !dbg !289
  %8 = load i32, ptr %3, align 4, !dbg !290
  call void @reader_release(i32 noundef %8), !dbg !291
  ret ptr null, !dbg !292
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !293 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
    #dbg_declare(ptr %1, !294, !DIExpression(), !295)
  %3 = load i32, ptr @g_cs_x, align 4, !dbg !296
  store i32 %3, ptr %1, align 4, !dbg !295
    #dbg_declare(ptr %2, !297, !DIExpression(), !298)
  %4 = load i32, ptr @g_cs_y, align 4, !dbg !299
  store i32 %4, ptr %2, align 4, !dbg !298
  %5 = load i32, ptr %1, align 4, !dbg !300
  %6 = load i32, ptr %2, align 4, !dbg !300
  %7 = icmp eq i32 %5, %6, !dbg !300
  br i1 %7, label %8, label %9, !dbg !303

8:                                                ; preds = %0
  br label %10, !dbg !303

9:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 78, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !300
  unreachable, !dbg !300

10:                                               ; preds = %8
  %11 = load i32, ptr %1, align 4, !dbg !304
  %12 = icmp eq i32 %11, 2, !dbg !304
  br i1 %12, label %13, label %14, !dbg !307

13:                                               ; preds = %10
  br label %15, !dbg !307

14:                                               ; preds = %10
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 79, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !304
  unreachable, !dbg !304

15:                                               ; preds = %13
  br label %16, !dbg !308

16:                                               ; preds = %15
  br label %17, !dbg !309

17:                                               ; preds = %16
  %18 = load i32, ptr %1, align 4, !dbg !311
  br label %19, !dbg !311

19:                                               ; preds = %17
  %20 = load i32, ptr %2, align 4, !dbg !313
  br label %21, !dbg !313

21:                                               ; preds = %19
  br label %22, !dbg !315

22:                                               ; preds = %21
  br label %23, !dbg !313

23:                                               ; preds = %22
  br label %24, !dbg !311

24:                                               ; preds = %23
  br label %25, !dbg !309

25:                                               ; preds = %24
  ret void, !dbg !317
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !318 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !319, !DIExpression(), !320)
    #dbg_declare(ptr %3, !321, !DIExpression(), !325)
  store i32 0, ptr %3, align 4, !dbg !325
  store i32 0, ptr %3, align 4, !dbg !326
  br label %4, !dbg !328

4:                                                ; preds = %9, %1
  %5 = load i32, ptr %3, align 4, !dbg !329
  %6 = icmp ult i32 %5, 2, !dbg !331
  br i1 %6, label %7, label %12, !dbg !332

7:                                                ; preds = %4
  %8 = load i32, ptr %2, align 4, !dbg !333
  call void @rec_seqlock_acquire(ptr noundef @lock, i32 noundef %8), !dbg !335
  br label %9, !dbg !336

9:                                                ; preds = %7
  %10 = load i32, ptr %3, align 4, !dbg !337
  %11 = add i32 %10, 1, !dbg !337
  store i32 %11, ptr %3, align 4, !dbg !337
  br label %4, !dbg !338, !llvm.loop !339

12:                                               ; preds = %4
  %13 = load i32, ptr @g_cs_x, align 4, !dbg !341
  %14 = add i32 %13, 1, !dbg !341
  store i32 %14, ptr @g_cs_x, align 4, !dbg !341
  %15 = load i32, ptr @g_cs_y, align 4, !dbg !342
  %16 = add i32 %15, 1, !dbg !342
  store i32 %16, ptr @g_cs_y, align 4, !dbg !342
  store i32 0, ptr %3, align 4, !dbg !343
  br label %17, !dbg !345

17:                                               ; preds = %21, %12
  %18 = load i32, ptr %3, align 4, !dbg !346
  %19 = icmp ult i32 %18, 2, !dbg !348
  br i1 %19, label %20, label %24, !dbg !349

20:                                               ; preds = %17
  call void @rec_seqlock_release(ptr noundef @lock), !dbg !350
  br label %21, !dbg !352

21:                                               ; preds = %20
  %22 = load i32, ptr %3, align 4, !dbg !353
  %23 = add i32 %22, 1, !dbg !353
  store i32 %23, ptr %3, align 4, !dbg !353
  br label %17, !dbg !354, !llvm.loop !355

24:                                               ; preds = %17
  ret void, !dbg !357
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_seqlock_acquire(ptr noundef %0, i32 noundef %1) #0 !dbg !358 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !362, !DIExpression(), !363)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !364, !DIExpression(), !363)
  %5 = load i32, ptr %4, align 4, !dbg !365
  %6 = icmp ne i32 %5, -1, !dbg !365
  br i1 %6, label %7, label %9, !dbg !365

7:                                                ; preds = %2
  br i1 true, label %8, label %9, !dbg !368

8:                                                ; preds = %7
  br label %10, !dbg !368

9:                                                ; preds = %7, %2
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 62, ptr noundef @__PRETTY_FUNCTION__.rec_seqlock_acquire) #5, !dbg !365
  unreachable, !dbg !365

10:                                               ; preds = %8
  %11 = load ptr, ptr %3, align 4, !dbg !369
  %12 = getelementptr inbounds %struct.rec_seqlock_s, ptr %11, i32 0, i32 1, !dbg !369
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12), !dbg !369
  %14 = load i32, ptr %4, align 4, !dbg !369
  %15 = icmp eq i32 %13, %14, !dbg !369
  br i1 %15, label %16, label %21, !dbg !363

16:                                               ; preds = %10
  %17 = load ptr, ptr %3, align 4, !dbg !371
  %18 = getelementptr inbounds %struct.rec_seqlock_s, ptr %17, i32 0, i32 2, !dbg !371
  %19 = load i32, ptr %18, align 4, !dbg !371
  %20 = add i32 %19, 1, !dbg !371
  store i32 %20, ptr %18, align 4, !dbg !371
  br label %27, !dbg !371

21:                                               ; preds = %10
  %22 = load ptr, ptr %3, align 4, !dbg !363
  %23 = getelementptr inbounds %struct.rec_seqlock_s, ptr %22, i32 0, i32 0, !dbg !363
  call void @seqlock_acquire(ptr noundef %23), !dbg !363
  %24 = load ptr, ptr %3, align 4, !dbg !363
  %25 = getelementptr inbounds %struct.rec_seqlock_s, ptr %24, i32 0, i32 1, !dbg !363
  %26 = load i32, ptr %4, align 4, !dbg !363
  call void @vatomic32_write_rlx(ptr noundef %25, i32 noundef %26), !dbg !363
  br label %27, !dbg !363

27:                                               ; preds = %21, %16
  ret void, !dbg !363
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_seqlock_release(ptr noundef %0) #0 !dbg !373 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !376, !DIExpression(), !377)
  %3 = load ptr, ptr %2, align 4, !dbg !378
  %4 = getelementptr inbounds %struct.rec_seqlock_s, ptr %3, i32 0, i32 2, !dbg !378
  %5 = load i32, ptr %4, align 4, !dbg !378
  %6 = icmp eq i32 %5, 0, !dbg !378
  br i1 %6, label %7, label %12, !dbg !377

7:                                                ; preds = %1
  %8 = load ptr, ptr %2, align 4, !dbg !380
  %9 = getelementptr inbounds %struct.rec_seqlock_s, ptr %8, i32 0, i32 1, !dbg !380
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef -1), !dbg !380
  %10 = load ptr, ptr %2, align 4, !dbg !380
  %11 = getelementptr inbounds %struct.rec_seqlock_s, ptr %10, i32 0, i32 0, !dbg !380
  call void @seqlock_release(ptr noundef %11), !dbg !380
  br label %17, !dbg !380

12:                                               ; preds = %1
  %13 = load ptr, ptr %2, align 4, !dbg !382
  %14 = getelementptr inbounds %struct.rec_seqlock_s, ptr %13, i32 0, i32 2, !dbg !382
  %15 = load i32, ptr %14, align 4, !dbg !382
  %16 = add i32 %15, -1, !dbg !382
  store i32 %16, ptr %14, align 4, !dbg !382
  br label %17

17:                                               ; preds = %12, %7
  ret void, !dbg !377
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !384 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !385, !DIExpression(), !386)
    #dbg_declare(ptr %3, !387, !DIExpression(), !388)
  store i32 0, ptr %3, align 4, !dbg !388
    #dbg_declare(ptr %4, !389, !DIExpression(), !390)
  store i32 0, ptr %4, align 4, !dbg !390
    #dbg_declare(ptr %5, !391, !DIExpression(), !393)
  store i32 0, ptr %5, align 4, !dbg !393
  br label %7, !dbg !394

7:                                                ; preds = %1
    #dbg_declare(ptr %6, !395, !DIExpression(), !399)
  call void @verification_loop_begin(), !dbg !399
  br label %8, !dbg !399

8:                                                ; preds = %12, %7
  call void @verification_spin_start(), !dbg !400
  %9 = call i32 @rec_seqlock_rbegin(ptr noundef @lock), !dbg !403
  store i32 %9, ptr %5, align 4, !dbg !405
  %10 = load i32, ptr @g_cs_x, align 4, !dbg !406
  store i32 %10, ptr %3, align 4, !dbg !407
  %11 = load i32, ptr @g_cs_y, align 4, !dbg !408
  store i32 %11, ptr %4, align 4, !dbg !409
  br label %12, !dbg !410

12:                                               ; preds = %8
  %13 = load i32, ptr %5, align 4, !dbg !411
  %14 = call zeroext i1 @rec_seqlock_rend(ptr noundef @lock, i32 noundef %13), !dbg !411
  %15 = xor i1 %14, true, !dbg !411
  %16 = zext i1 %15 to i8, !dbg !411
  store i8 %16, ptr %6, align 1, !dbg !411
  %17 = load i8, ptr %6, align 1, !dbg !411
  %18 = trunc i8 %17 to i1, !dbg !411
  %19 = xor i1 %18, true, !dbg !411
  %20 = zext i1 %19 to i32, !dbg !411
  call void @verification_spin_end(i32 noundef %20), !dbg !411
  %21 = load i8, ptr %6, align 1, !dbg !411
  %22 = trunc i8 %21 to i1, !dbg !411
  br i1 %22, label %8, label %23, !dbg !410, !llvm.loop !412

23:                                               ; preds = %12
  br label %24, !dbg !411

24:                                               ; preds = %23
  %25 = load i32, ptr %3, align 4, !dbg !413
  %26 = load i32, ptr %4, align 4, !dbg !413
  %27 = icmp eq i32 %25, %26, !dbg !413
  br i1 %27, label %28, label %29, !dbg !416

28:                                               ; preds = %24
  br label %30, !dbg !416

29:                                               ; preds = %24
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 62, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !413
  unreachable, !dbg !413

30:                                               ; preds = %28
  %31 = load i32, ptr %5, align 4, !dbg !417
  %32 = urem i32 %31, 2, !dbg !417
  %33 = icmp eq i32 %32, 0, !dbg !417
  br i1 %33, label %34, label %35, !dbg !420

34:                                               ; preds = %30
  br label %36, !dbg !420

35:                                               ; preds = %30
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 63, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !417
  unreachable, !dbg !417

36:                                               ; preds = %34
  br label %37, !dbg !421

37:                                               ; preds = %36
  br label %38, !dbg !422

38:                                               ; preds = %37
  %39 = load i32, ptr %2, align 4, !dbg !424
  br label %40, !dbg !424

40:                                               ; preds = %38
  %41 = load i32, ptr %3, align 4, !dbg !426
  br label %42, !dbg !426

42:                                               ; preds = %40
  %43 = load i32, ptr %4, align 4, !dbg !428
  br label %44, !dbg !428

44:                                               ; preds = %42
  br label %45, !dbg !430

45:                                               ; preds = %44
  br label %46, !dbg !428

46:                                               ; preds = %45
  br label %47, !dbg !426

47:                                               ; preds = %46
  br label %48, !dbg !424

48:                                               ; preds = %47
  br label %49, !dbg !422

49:                                               ; preds = %48
  ret void, !dbg !432
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !433 {
  ret void, !dbg !435
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !436 {
  ret void, !dbg !437
}

; Function Attrs: noinline nounwind optnone
define internal i32 @rec_seqlock_rbegin(ptr noundef %0) #0 !dbg !438 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !441, !DIExpression(), !442)
  %3 = load ptr, ptr %2, align 4, !dbg !443
  %4 = getelementptr inbounds %struct.rec_seqlock_s, ptr %3, i32 0, i32 0, !dbg !444
  %5 = call i32 @seqlock_rbegin(ptr noundef %4), !dbg !445
  ret i32 %5, !dbg !446
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @rec_seqlock_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !447 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !450, !DIExpression(), !451)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !452, !DIExpression(), !453)
  %5 = load ptr, ptr %3, align 4, !dbg !454
  %6 = getelementptr inbounds %struct.rec_seqlock_s, ptr %5, i32 0, i32 0, !dbg !455
  %7 = load i32, ptr %4, align 4, !dbg !456
  %8 = call zeroext i1 @seqlock_rend(ptr noundef %6, i32 noundef %7), !dbg !457
  ret i1 %8, !dbg !458
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !459 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !462, !DIExpression(), !463)
  ret void, !dbg !464
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @rec_seqlock_init(ptr noundef %0) #0 !dbg !465 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !466, !DIExpression(), !467)
  %3 = load ptr, ptr %2, align 4, !dbg !467
  %4 = getelementptr inbounds %struct.rec_seqlock_s, ptr %3, i32 0, i32 0, !dbg !467
  call void @seqlock_init(ptr noundef %4), !dbg !467
  %5 = load ptr, ptr %2, align 4, !dbg !467
  %6 = getelementptr inbounds %struct.rec_seqlock_s, ptr %5, i32 0, i32 1, !dbg !467
  call void @vatomic32_init(ptr noundef %6, i32 noundef -1), !dbg !467
  %7 = load ptr, ptr %2, align 4, !dbg !467
  %8 = getelementptr inbounds %struct.rec_seqlock_s, ptr %7, i32 0, i32 2, !dbg !467
  store i32 0, ptr %8, align 4, !dbg !467
  ret void, !dbg !467
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !468 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !474, !DIExpression(), !475)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !476, !srcloc !477
    #dbg_declare(ptr %3, !478, !DIExpression(), !479)
  %5 = load ptr, ptr %2, align 4, !dbg !480
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !481
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !482
  store i32 %7, ptr %4, align 4, !dbg !482
  %8 = load i32, ptr %4, align 4, !dbg !482
  store i32 %8, ptr %3, align 4, !dbg !479
  call void asm sideeffect "", "~{memory}"() #4, !dbg !483, !srcloc !484
  %9 = load i32, ptr %3, align 4, !dbg !485
  ret i32 %9, !dbg !486
}

; Function Attrs: noinline nounwind optnone
define internal void @seqlock_acquire(ptr noundef %0) #0 !dbg !487 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !491, !DIExpression(), !492)
    #dbg_declare(ptr %3, !493, !DIExpression(), !494)
  store i32 0, ptr %3, align 4, !dbg !494
    #dbg_declare(ptr %4, !495, !DIExpression(), !496)
  store i32 0, ptr %4, align 4, !dbg !496
  br label %5, !dbg !497

5:                                                ; preds = %19, %1
  %6 = load ptr, ptr %2, align 4, !dbg !498
  %7 = call i32 @_seqlock_await_even(ptr noundef %6), !dbg !500
  store i32 %7, ptr %3, align 4, !dbg !501
  %8 = load ptr, ptr %2, align 4, !dbg !502
  %9 = getelementptr inbounds %struct.seqlock_s, ptr %8, i32 0, i32 0, !dbg !503
  %10 = load i32, ptr %3, align 4, !dbg !504
  %11 = load i32, ptr %3, align 4, !dbg !505
  %12 = add i32 %11, 1, !dbg !506
  %13 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %9, i32 noundef %10, i32 noundef %12), !dbg !507
  store i32 %13, ptr %4, align 4, !dbg !508
  %14 = load i32, ptr %4, align 4, !dbg !509
  %15 = load i32, ptr %3, align 4, !dbg !511
  %16 = icmp eq i32 %14, %15, !dbg !512
  br i1 %16, label %17, label %18, !dbg !513

17:                                               ; preds = %5
  br label %20, !dbg !514

18:                                               ; preds = %5
  br label %19, !dbg !516

19:                                               ; preds = %18
  br i1 true, label %5, label %20, !dbg !516, !llvm.loop !517

20:                                               ; preds = %19, %17
  call void @vatomic_fence_rel(), !dbg !519
  ret void, !dbg !520
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !521 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !525, !DIExpression(), !526)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !527, !DIExpression(), !528)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !529, !srcloc !530
  %6 = load ptr, ptr %3, align 4, !dbg !531
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !532
  %8 = load i32, ptr %4, align 4, !dbg !533
  store i32 %8, ptr %5, align 4, !dbg !534
  %9 = load i32, ptr %5, align 4, !dbg !534
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !534
  call void asm sideeffect "", "~{memory}"() #4, !dbg !535, !srcloc !536
  ret void, !dbg !537
}

; Function Attrs: noinline nounwind optnone
define internal i32 @_seqlock_await_even(ptr noundef %0) #0 !dbg !538 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !541, !DIExpression(), !542)
    #dbg_declare(ptr %3, !543, !DIExpression(), !544)
  %4 = load ptr, ptr %2, align 4, !dbg !545
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !546
  %6 = call i32 @vatomic32_read_acq(ptr noundef %5), !dbg !547
  store i32 %6, ptr %3, align 4, !dbg !544
  br label %7, !dbg !548

7:                                                ; preds = %11, %1
  %8 = load i32, ptr %3, align 4, !dbg !549
  %9 = and i32 %8, 1, !dbg !549
  %10 = icmp eq i32 %9, 1, !dbg !549
  br i1 %10, label %11, label %16, !dbg !548

11:                                               ; preds = %7
  %12 = load ptr, ptr %2, align 4, !dbg !550
  %13 = getelementptr inbounds %struct.seqlock_s, ptr %12, i32 0, i32 0, !dbg !552
  %14 = load i32, ptr %3, align 4, !dbg !553
  %15 = call i32 @vatomic32_await_neq_acq(ptr noundef %13, i32 noundef %14), !dbg !554
  store i32 %15, ptr %3, align 4, !dbg !555
  br label %7, !dbg !548, !llvm.loop !556

16:                                               ; preds = %7
  %17 = load i32, ptr %3, align 4, !dbg !558
  %18 = and i32 %17, 1, !dbg !558
  %19 = icmp eq i32 %18, 0, !dbg !558
  br i1 %19, label %20, label %21, !dbg !561

20:                                               ; preds = %16
  br label %22, !dbg !561

21:                                               ; preds = %16
  call void @__assert_fail(ptr noundef @.str.8, ptr noundef @.str.9, i32 noundef 54, ptr noundef @__PRETTY_FUNCTION__._seqlock_await_even) #5, !dbg !558
  unreachable, !dbg !558

22:                                               ; preds = %20
  %23 = load i32, ptr %3, align 4, !dbg !562
  ret i32 %23, !dbg !563
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !564 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !567, !DIExpression(), !568)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !569, !DIExpression(), !570)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !571, !DIExpression(), !572)
    #dbg_declare(ptr %7, !573, !DIExpression(), !574)
  %10 = load i32, ptr %5, align 4, !dbg !575
  store i32 %10, ptr %7, align 4, !dbg !574
  call void asm sideeffect "", "~{memory}"() #4, !dbg !576, !srcloc !577
  %11 = load ptr, ptr %4, align 4, !dbg !578
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !579
  %13 = load i32, ptr %6, align 4, !dbg !580
  store i32 %13, ptr %8, align 4, !dbg !581
  %14 = load i32, ptr %7, align 4, !dbg !581
  %15 = load i32, ptr %8, align 4, !dbg !581
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !581
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !581
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !581
  br i1 %18, label %20, label %19, !dbg !581

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !581
  br label %20, !dbg !581

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !581
  store i8 %21, ptr %9, align 1, !dbg !581
  %22 = load i8, ptr %9, align 1, !dbg !581
  %23 = trunc i8 %22 to i1, !dbg !581
  call void asm sideeffect "", "~{memory}"() #4, !dbg !582, !srcloc !583
  %24 = load i32, ptr %7, align 4, !dbg !584
  ret i32 %24, !dbg !585
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_rel() #0 !dbg !586 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !587, !srcloc !588
  fence release, !dbg !589
  call void asm sideeffect "", "~{memory}"() #4, !dbg !590, !srcloc !591
  ret void, !dbg !592
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !593 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !594, !DIExpression(), !595)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !596, !srcloc !597
    #dbg_declare(ptr %3, !598, !DIExpression(), !599)
  %5 = load ptr, ptr %2, align 4, !dbg !600
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !601
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !602
  store i32 %7, ptr %4, align 4, !dbg !602
  %8 = load i32, ptr %4, align 4, !dbg !602
  store i32 %8, ptr %3, align 4, !dbg !599
  call void asm sideeffect "", "~{memory}"() #4, !dbg !603, !srcloc !604
  %9 = load i32, ptr %3, align 4, !dbg !605
  ret i32 %9, !dbg !606
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !607 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !611, !DIExpression(), !612)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !613, !DIExpression(), !614)
    #dbg_declare(ptr %5, !615, !DIExpression(), !616)
  store i32 0, ptr %5, align 4, !dbg !616
    #dbg_declare(ptr %6, !617, !DIExpression(), !619)
  store i32 0, ptr %6, align 4, !dbg !619
  br label %7, !dbg !619

7:                                                ; preds = %18, %2
  %8 = load ptr, ptr %3, align 4, !dbg !620
  %9 = call i32 @vatomic32_read_acq(ptr noundef %8), !dbg !620
  store i32 %9, ptr %5, align 4, !dbg !620
  %10 = load i32, ptr %5, align 4, !dbg !620
  %11 = load i32, ptr %4, align 4, !dbg !620
  %12 = icmp eq i32 %10, %11, !dbg !620
  %13 = zext i1 %12 to i32, !dbg !620
  store i32 %13, ptr %6, align 4, !dbg !620
  %14 = load i32, ptr %6, align 4, !dbg !620
  %15 = icmp ne i32 %14, 0, !dbg !619
  br i1 %15, label %16, label %19, !dbg !619

16:                                               ; preds = %7
  br label %17, !dbg !622

17:                                               ; preds = %16
  br label %18, !dbg !624

18:                                               ; preds = %17
  br label %7, !dbg !620, !llvm.loop !626

19:                                               ; preds = %7
  %20 = load i32, ptr %5, align 4, !dbg !628
  ret i32 %20, !dbg !629
}

; Function Attrs: noinline nounwind optnone
define internal void @seqlock_release(ptr noundef %0) #0 !dbg !630 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !631, !DIExpression(), !632)
    #dbg_declare(ptr %3, !633, !DIExpression(), !634)
  %4 = load ptr, ptr %2, align 4, !dbg !635
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !636
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !637
  store i32 %6, ptr %3, align 4, !dbg !634
  %7 = load i32, ptr %3, align 4, !dbg !638
  %8 = and i32 %7, 1, !dbg !638
  %9 = icmp eq i32 %8, 1, !dbg !638
  br i1 %9, label %10, label %11, !dbg !641

10:                                               ; preds = %1
  br label %12, !dbg !641

11:                                               ; preds = %1
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.9, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.seqlock_release) #5, !dbg !638
  unreachable, !dbg !638

12:                                               ; preds = %10
  %13 = load ptr, ptr %2, align 4, !dbg !642
  %14 = getelementptr inbounds %struct.seqlock_s, ptr %13, i32 0, i32 0, !dbg !643
  %15 = load i32, ptr %3, align 4, !dbg !644
  %16 = add i32 %15, 1, !dbg !645
  call void @vatomic32_write_rel(ptr noundef %14, i32 noundef %16), !dbg !646
  ret void, !dbg !647
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !648 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !649, !DIExpression(), !650)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !651, !DIExpression(), !652)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !653, !srcloc !654
  %6 = load ptr, ptr %3, align 4, !dbg !655
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !656
  %8 = load i32, ptr %4, align 4, !dbg !657
  store i32 %8, ptr %5, align 4, !dbg !658
  %9 = load i32, ptr %5, align 4, !dbg !658
  store atomic i32 %9, ptr %7 release, align 4, !dbg !658
  call void asm sideeffect "", "~{memory}"() #4, !dbg !659, !srcloc !660
  ret void, !dbg !661
}

; Function Attrs: noinline nounwind optnone
define internal i32 @seqlock_rbegin(ptr noundef %0) #0 !dbg !662 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !663, !DIExpression(), !664)
  %3 = load ptr, ptr %2, align 4, !dbg !665
  %4 = call i32 @_seqlock_await_even(ptr noundef %3), !dbg !666
  ret i32 %4, !dbg !667
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @seqlock_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !668 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !671, !DIExpression(), !672)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !673, !DIExpression(), !674)
  %5 = load i32, ptr %4, align 4, !dbg !675
  %6 = and i32 %5, 1, !dbg !675
  %7 = icmp eq i32 %6, 0, !dbg !675
  br i1 %7, label %8, label %9, !dbg !678

8:                                                ; preds = %2
  br label %10, !dbg !678

9:                                                ; preds = %2
  call void @__assert_fail(ptr noundef @.str.11, ptr noundef @.str.9, i32 noundef 156, ptr noundef @__PRETTY_FUNCTION__.seqlock_rend) #5, !dbg !675
  unreachable, !dbg !675

10:                                               ; preds = %8
  call void @vatomic_fence_acq(), !dbg !679
  %11 = load ptr, ptr %3, align 4, !dbg !680
  %12 = getelementptr inbounds %struct.seqlock_s, ptr %11, i32 0, i32 0, !dbg !681
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12), !dbg !682
  %14 = load i32, ptr %4, align 4, !dbg !683
  %15 = icmp eq i32 %13, %14, !dbg !684
  ret i1 %15, !dbg !685
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_acq() #0 !dbg !686 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !687, !srcloc !688
  fence acquire, !dbg !689
  call void asm sideeffect "", "~{memory}"() #4, !dbg !690, !srcloc !691
  ret void, !dbg !692
}

; Function Attrs: noinline nounwind optnone
define internal void @seqlock_init(ptr noundef %0) #0 !dbg !693 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !694, !DIExpression(), !695)
  %3 = load ptr, ptr %2, align 4, !dbg !696
  %4 = getelementptr inbounds %struct.seqlock_s, ptr %3, i32 0, i32 0, !dbg !697
  call void @vatomic32_write_rlx(ptr noundef %4, i32 noundef 0), !dbg !698
  ret void, !dbg !699
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !700 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !701, !DIExpression(), !702)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !703, !DIExpression(), !704)
  %5 = load ptr, ptr %3, align 4, !dbg !705
  %6 = load i32, ptr %4, align 4, !dbg !706
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !707
  ret void, !dbg !708
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !709 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !710, !DIExpression(), !711)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !712, !DIExpression(), !713)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !714, !srcloc !715
  %6 = load ptr, ptr %3, align 4, !dbg !716
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !717
  %8 = load i32, ptr %4, align 4, !dbg !718
  store i32 %8, ptr %5, align 4, !dbg !719
  %9 = load i32, ptr %5, align 4, !dbg !719
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !719
  call void asm sideeffect "", "~{memory}"() #4, !dbg !720, !srcloc !721
  ret void, !dbg !722
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { nounwind }
attributes #5 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!125, !126, !127, !128, !129, !130, !131}
!llvm.ident = !{!132}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !19, line: 27, type: !110, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/rec_seqlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "84779c2b33cd3a04364228bc6e086e05")
!4 = !{!5, !6, !13}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 26, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !11, line: 42, baseType: !12)
!11 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !14)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !15, line: 85, baseType: !12)
!15 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!16 = !{!17, !24, !29, !35, !40, !42, !47, !0, !49, !51, !53, !59, !64, !69, !74, !80, !85, !90, !95, !100, !105}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 62, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "libvsync/test/spinlock/rec_seqlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "84779c2b33cd3a04364228bc6e086e05")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 56, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 7)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 62, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 336, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 42)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 62, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 208, elements: !33)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !{!34}
!34 = !DISubrange(count: 26)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !19, line: 63, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 104, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 13)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !19, line: 78, type: !20, isLocal: true, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !19, line: 78, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 128, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 16)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !19, line: 79, type: !20, isLocal: true, isDefinition: true)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 29, type: !6, isLocal: false, isDefinition: true)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 30, type: !6, isLocal: false, isDefinition: true)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !55, line: 61, type: !56, isLocal: true, isDefinition: true)
!55 = !DIFile(filename: "libvsync/include/vsync/spinlock/rec_seqlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "bffaebd8fa2e4419656ae30b0d28801a")
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 184, elements: !57)
!57 = !{!58}
!58 = !DISubrange(count: 23)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !55, line: 61, type: !61, isLocal: true, isDefinition: true)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 384, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 48)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(scope: null, file: !55, line: 61, type: !66, isLocal: true, isDefinition: true)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 408, elements: !67)
!67 = !{!68}
!68 = !DISubrange(count: 51)
!69 = !DIGlobalVariableExpression(var: !70, expr: !DIExpression())
!70 = distinct !DIGlobalVariable(scope: null, file: !55, line: 61, type: !71, isLocal: true, isDefinition: true)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 424, elements: !72)
!72 = !{!73}
!73 = !DISubrange(count: 53)
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(scope: null, file: !76, line: 54, type: !77, isLocal: true, isDefinition: true)
!76 = !DIFile(filename: "libvsync/include/vsync/spinlock/seqlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e17cc65a7830dd6905be4bcf167f24d7")
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 168, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 21)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !76, line: 54, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 376, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 47)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !76, line: 54, type: !87, isLocal: true, isDefinition: true)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 352, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 44)
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(scope: null, file: !76, line: 118, type: !92, isLocal: true, isDefinition: true)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 216, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 27)
!95 = !DIGlobalVariableExpression(var: !96, expr: !DIExpression())
!96 = distinct !DIGlobalVariable(scope: null, file: !76, line: 118, type: !97, isLocal: true, isDefinition: true)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 272, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 34)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !76, line: 156, type: !102, isLocal: true, isDefinition: true)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 144, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 18)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !76, line: 156, type: !107, isLocal: true, isDefinition: true)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 368, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 46)
!110 = !DIDerivedType(tag: DW_TAG_typedef, name: "rec_seqlock_t", file: !55, line: 61, baseType: !111)
!111 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rec_seqlock_s", file: !55, line: 61, size: 96, elements: !112)
!112 = !{!113, !123, !124}
!113 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !111, file: !55, line: 61, baseType: !114, size: 32)
!114 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqlock_t", file: !76, line: 33, baseType: !115)
!115 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seqlock_s", file: !76, line: 30, size: 32, elements: !116)
!116 = !{!117}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "seqcount", scope: !115, file: !76, line: 32, baseType: !118, size: 32, align: 32)
!118 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !119, line: 35, baseType: !120)
!119 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!120 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !119, line: 33, size: 32, align: 32, elements: !121)
!121 = !{!122}
!122 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !120, file: !119, line: 34, baseType: !6, size: 32)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !111, file: !55, line: 61, baseType: !118, size: 32, align: 32, offset: 32)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !111, file: !55, line: 61, baseType: !6, size: 32, offset: 64)
!125 = !{i32 7, !"Dwarf Version", i32 5}
!126 = !{i32 2, !"Debug Info Version", i32 3}
!127 = !{i32 1, !"wchar_size", i32 4}
!128 = !{i32 1, !"min_enum_size", i32 4}
!129 = !{i32 8, !"PIC Level", i32 2}
!130 = !{i32 7, !"PIE Level", i32 2}
!131 = !{i32 7, !"frame-pointer", i32 2}
!132 = !{!"Debian clang version 19.1.7 (3+b1)"}
!133 = distinct !DISubprogram(name: "post", scope: !134, file: !134, line: 68, type: !135, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!134 = !DIFile(filename: "libvsync/test/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "90c8963b4d7f6f3d010798e5c37e672f")
!135 = !DISubroutineType(types: !136)
!136 = !{null}
!137 = !DILocation(line: 70, column: 1, scope: !133)
!138 = distinct !DISubprogram(name: "check", scope: !134, file: !134, line: 86, type: !135, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!139 = !DILocation(line: 88, column: 1, scope: !138)
!140 = distinct !DISubprogram(name: "writer_acquire", scope: !134, file: !134, line: 90, type: !141, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!141 = !DISubroutineType(types: !142)
!142 = !{null, !6}
!143 = !{}
!144 = !DILocalVariable(name: "tid", arg: 1, scope: !140, file: !134, line: 90, type: !6)
!145 = !DILocation(line: 90, column: 26, scope: !140)
!146 = !DILocation(line: 92, column: 5, scope: !140)
!147 = !DILocation(line: 92, column: 5, scope: !148)
!148 = distinct !DILexicalBlock(scope: !140, file: !134, line: 92, column: 5)
!149 = !DILocation(line: 92, column: 5, scope: !150)
!150 = distinct !DILexicalBlock(scope: !148, file: !134, line: 92, column: 5)
!151 = !DILocation(line: 92, column: 5, scope: !152)
!152 = distinct !DILexicalBlock(scope: !150, file: !134, line: 92, column: 5)
!153 = !DILocation(line: 93, column: 1, scope: !140)
!154 = distinct !DISubprogram(name: "writer_release", scope: !134, file: !134, line: 95, type: !141, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!155 = !DILocalVariable(name: "tid", arg: 1, scope: !154, file: !134, line: 95, type: !6)
!156 = !DILocation(line: 95, column: 26, scope: !154)
!157 = !DILocation(line: 97, column: 5, scope: !154)
!158 = !DILocation(line: 97, column: 5, scope: !159)
!159 = distinct !DILexicalBlock(scope: !154, file: !134, line: 97, column: 5)
!160 = !DILocation(line: 97, column: 5, scope: !161)
!161 = distinct !DILexicalBlock(scope: !159, file: !134, line: 97, column: 5)
!162 = !DILocation(line: 97, column: 5, scope: !163)
!163 = distinct !DILexicalBlock(scope: !161, file: !134, line: 97, column: 5)
!164 = !DILocation(line: 98, column: 1, scope: !154)
!165 = distinct !DISubprogram(name: "reader_acquire", scope: !134, file: !134, line: 100, type: !141, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!166 = !DILocalVariable(name: "tid", arg: 1, scope: !165, file: !134, line: 100, type: !6)
!167 = !DILocation(line: 100, column: 26, scope: !165)
!168 = !DILocation(line: 102, column: 5, scope: !165)
!169 = !DILocation(line: 102, column: 5, scope: !170)
!170 = distinct !DILexicalBlock(scope: !165, file: !134, line: 102, column: 5)
!171 = !DILocation(line: 102, column: 5, scope: !172)
!172 = distinct !DILexicalBlock(scope: !170, file: !134, line: 102, column: 5)
!173 = !DILocation(line: 102, column: 5, scope: !174)
!174 = distinct !DILexicalBlock(scope: !172, file: !134, line: 102, column: 5)
!175 = !DILocation(line: 103, column: 1, scope: !165)
!176 = distinct !DISubprogram(name: "reader_release", scope: !134, file: !134, line: 105, type: !141, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!177 = !DILocalVariable(name: "tid", arg: 1, scope: !176, file: !134, line: 105, type: !6)
!178 = !DILocation(line: 105, column: 26, scope: !176)
!179 = !DILocation(line: 107, column: 5, scope: !176)
!180 = !DILocation(line: 107, column: 5, scope: !181)
!181 = distinct !DILexicalBlock(scope: !176, file: !134, line: 107, column: 5)
!182 = !DILocation(line: 107, column: 5, scope: !183)
!183 = distinct !DILexicalBlock(scope: !181, file: !134, line: 107, column: 5)
!184 = !DILocation(line: 107, column: 5, scope: !185)
!185 = distinct !DILexicalBlock(scope: !183, file: !134, line: 107, column: 5)
!186 = !DILocation(line: 108, column: 1, scope: !176)
!187 = distinct !DISubprogram(name: "main", scope: !134, file: !134, line: 162, type: !188, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!188 = !DISubroutineType(types: !189)
!189 = !{!190}
!190 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!191 = !DILocalVariable(name: "t", scope: !187, file: !134, line: 164, type: !192)
!192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !193, size: 128, elements: !196)
!193 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !194, line: 27, baseType: !195)
!194 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!195 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!196 = !{!197}
!197 = !DISubrange(count: 4)
!198 = !DILocation(line: 164, column: 15, scope: !187)
!199 = !DILocation(line: 171, column: 5, scope: !187)
!200 = !DILocalVariable(name: "i", scope: !201, file: !134, line: 173, type: !13)
!201 = distinct !DILexicalBlock(scope: !187, file: !134, line: 173, column: 5)
!202 = !DILocation(line: 173, column: 21, scope: !201)
!203 = !DILocation(line: 173, column: 10, scope: !201)
!204 = !DILocation(line: 173, column: 28, scope: !205)
!205 = distinct !DILexicalBlock(scope: !201, file: !134, line: 173, column: 5)
!206 = !DILocation(line: 173, column: 30, scope: !205)
!207 = !DILocation(line: 173, column: 5, scope: !201)
!208 = !DILocation(line: 174, column: 33, scope: !209)
!209 = distinct !DILexicalBlock(scope: !205, file: !134, line: 173, column: 47)
!210 = !DILocation(line: 174, column: 31, scope: !209)
!211 = !DILocation(line: 174, column: 56, scope: !209)
!212 = !DILocation(line: 174, column: 48, scope: !209)
!213 = !DILocation(line: 174, column: 15, scope: !209)
!214 = !DILocation(line: 175, column: 5, scope: !209)
!215 = !DILocation(line: 173, column: 43, scope: !205)
!216 = !DILocation(line: 173, column: 5, scope: !205)
!217 = distinct !{!217, !207, !218, !219}
!218 = !DILocation(line: 175, column: 5, scope: !201)
!219 = !{!"llvm.loop.mustprogress"}
!220 = !DILocalVariable(name: "i", scope: !221, file: !134, line: 177, type: !13)
!221 = distinct !DILexicalBlock(scope: !187, file: !134, line: 177, column: 5)
!222 = !DILocation(line: 177, column: 21, scope: !221)
!223 = !DILocation(line: 177, column: 10, scope: !221)
!224 = !DILocation(line: 177, column: 35, scope: !225)
!225 = distinct !DILexicalBlock(scope: !221, file: !134, line: 177, column: 5)
!226 = !DILocation(line: 177, column: 37, scope: !225)
!227 = !DILocation(line: 177, column: 5, scope: !221)
!228 = !DILocation(line: 178, column: 33, scope: !229)
!229 = distinct !DILexicalBlock(scope: !225, file: !134, line: 177, column: 54)
!230 = !DILocation(line: 178, column: 31, scope: !229)
!231 = !DILocation(line: 178, column: 56, scope: !229)
!232 = !DILocation(line: 178, column: 48, scope: !229)
!233 = !DILocation(line: 178, column: 15, scope: !229)
!234 = !DILocation(line: 179, column: 5, scope: !229)
!235 = !DILocation(line: 177, column: 50, scope: !225)
!236 = !DILocation(line: 177, column: 5, scope: !225)
!237 = distinct !{!237, !227, !238, !219}
!238 = !DILocation(line: 179, column: 5, scope: !221)
!239 = !DILocation(line: 181, column: 5, scope: !187)
!240 = !DILocalVariable(name: "i", scope: !241, file: !134, line: 183, type: !13)
!241 = distinct !DILexicalBlock(scope: !187, file: !134, line: 183, column: 5)
!242 = !DILocation(line: 183, column: 21, scope: !241)
!243 = !DILocation(line: 183, column: 10, scope: !241)
!244 = !DILocation(line: 183, column: 28, scope: !245)
!245 = distinct !DILexicalBlock(scope: !241, file: !134, line: 183, column: 5)
!246 = !DILocation(line: 183, column: 30, scope: !245)
!247 = !DILocation(line: 183, column: 5, scope: !241)
!248 = !DILocation(line: 184, column: 30, scope: !249)
!249 = distinct !DILexicalBlock(scope: !245, file: !134, line: 183, column: 47)
!250 = !DILocation(line: 184, column: 28, scope: !249)
!251 = !DILocation(line: 184, column: 15, scope: !249)
!252 = !DILocation(line: 185, column: 5, scope: !249)
!253 = !DILocation(line: 183, column: 43, scope: !245)
!254 = !DILocation(line: 183, column: 5, scope: !245)
!255 = distinct !{!255, !247, !256, !219}
!256 = !DILocation(line: 185, column: 5, scope: !241)
!257 = !DILocation(line: 192, column: 5, scope: !187)
!258 = !DILocation(line: 193, column: 5, scope: !187)
!259 = !DILocation(line: 195, column: 5, scope: !187)
!260 = distinct !DISubprogram(name: "init", scope: !19, file: !19, line: 68, type: !135, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!261 = !DILocation(line: 70, column: 5, scope: !260)
!262 = !DILocation(line: 71, column: 1, scope: !260)
!263 = distinct !DISubprogram(name: "writer", scope: !134, file: !134, line: 141, type: !264, scopeLine: 142, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!264 = !DISubroutineType(types: !265)
!265 = !{!5, !5}
!266 = !DILocalVariable(name: "arg", arg: 1, scope: !263, file: !134, line: 141, type: !5)
!267 = !DILocation(line: 141, column: 14, scope: !263)
!268 = !DILocalVariable(name: "tid", scope: !263, file: !134, line: 143, type: !6)
!269 = !DILocation(line: 143, column: 15, scope: !263)
!270 = !DILocation(line: 143, column: 44, scope: !263)
!271 = !DILocation(line: 143, column: 32, scope: !263)
!272 = !DILocation(line: 144, column: 20, scope: !263)
!273 = !DILocation(line: 144, column: 5, scope: !263)
!274 = !DILocation(line: 145, column: 15, scope: !263)
!275 = !DILocation(line: 145, column: 5, scope: !263)
!276 = !DILocation(line: 146, column: 20, scope: !263)
!277 = !DILocation(line: 146, column: 5, scope: !263)
!278 = !DILocation(line: 147, column: 5, scope: !263)
!279 = distinct !DISubprogram(name: "reader", scope: !134, file: !134, line: 151, type: !264, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!280 = !DILocalVariable(name: "arg", arg: 1, scope: !279, file: !134, line: 151, type: !5)
!281 = !DILocation(line: 151, column: 14, scope: !279)
!282 = !DILocalVariable(name: "tid", scope: !279, file: !134, line: 153, type: !6)
!283 = !DILocation(line: 153, column: 15, scope: !279)
!284 = !DILocation(line: 153, column: 44, scope: !279)
!285 = !DILocation(line: 153, column: 32, scope: !279)
!286 = !DILocation(line: 154, column: 20, scope: !279)
!287 = !DILocation(line: 154, column: 5, scope: !279)
!288 = !DILocation(line: 155, column: 15, scope: !279)
!289 = !DILocation(line: 155, column: 5, scope: !279)
!290 = !DILocation(line: 156, column: 20, scope: !279)
!291 = !DILocation(line: 156, column: 5, scope: !279)
!292 = !DILocation(line: 158, column: 5, scope: !279)
!293 = distinct !DISubprogram(name: "fini", scope: !19, file: !19, line: 74, type: !135, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!294 = !DILocalVariable(name: "x", scope: !293, file: !19, line: 76, type: !6)
!295 = !DILocation(line: 76, column: 15, scope: !293)
!296 = !DILocation(line: 76, column: 19, scope: !293)
!297 = !DILocalVariable(name: "y", scope: !293, file: !19, line: 77, type: !6)
!298 = !DILocation(line: 77, column: 15, scope: !293)
!299 = !DILocation(line: 77, column: 19, scope: !293)
!300 = !DILocation(line: 78, column: 5, scope: !301)
!301 = distinct !DILexicalBlock(scope: !302, file: !19, line: 78, column: 5)
!302 = distinct !DILexicalBlock(scope: !293, file: !19, line: 78, column: 5)
!303 = !DILocation(line: 78, column: 5, scope: !302)
!304 = !DILocation(line: 79, column: 5, scope: !305)
!305 = distinct !DILexicalBlock(scope: !306, file: !19, line: 79, column: 5)
!306 = distinct !DILexicalBlock(scope: !293, file: !19, line: 79, column: 5)
!307 = !DILocation(line: 79, column: 5, scope: !306)
!308 = !DILocation(line: 80, column: 5, scope: !293)
!309 = !DILocation(line: 80, column: 5, scope: !310)
!310 = distinct !DILexicalBlock(scope: !293, file: !19, line: 80, column: 5)
!311 = !DILocation(line: 80, column: 5, scope: !312)
!312 = distinct !DILexicalBlock(scope: !310, file: !19, line: 80, column: 5)
!313 = !DILocation(line: 80, column: 5, scope: !314)
!314 = distinct !DILexicalBlock(scope: !312, file: !19, line: 80, column: 5)
!315 = !DILocation(line: 80, column: 5, scope: !316)
!316 = distinct !DILexicalBlock(scope: !314, file: !19, line: 80, column: 5)
!317 = !DILocation(line: 81, column: 1, scope: !293)
!318 = distinct !DISubprogram(name: "writer_cs", scope: !19, file: !19, line: 33, type: !141, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!319 = !DILocalVariable(name: "tid", arg: 1, scope: !318, file: !19, line: 33, type: !6)
!320 = !DILocation(line: 33, column: 21, scope: !318)
!321 = !DILocalVariable(name: "i", scope: !318, file: !19, line: 35, type: !322)
!322 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !7, line: 51, baseType: !323)
!323 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !324, line: 18, baseType: !12)
!324 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!325 = !DILocation(line: 35, column: 13, scope: !318)
!326 = !DILocation(line: 37, column: 12, scope: !327)
!327 = distinct !DILexicalBlock(scope: !318, file: !19, line: 37, column: 5)
!328 = !DILocation(line: 37, column: 10, scope: !327)
!329 = !DILocation(line: 37, column: 17, scope: !330)
!330 = distinct !DILexicalBlock(scope: !327, file: !19, line: 37, column: 5)
!331 = !DILocation(line: 37, column: 19, scope: !330)
!332 = !DILocation(line: 37, column: 5, scope: !327)
!333 = !DILocation(line: 38, column: 36, scope: !334)
!334 = distinct !DILexicalBlock(scope: !330, file: !19, line: 37, column: 41)
!335 = !DILocation(line: 38, column: 9, scope: !334)
!336 = !DILocation(line: 39, column: 5, scope: !334)
!337 = !DILocation(line: 37, column: 37, scope: !330)
!338 = !DILocation(line: 37, column: 5, scope: !330)
!339 = distinct !{!339, !332, !340, !219}
!340 = !DILocation(line: 39, column: 5, scope: !327)
!341 = !DILocation(line: 40, column: 11, scope: !318)
!342 = !DILocation(line: 41, column: 11, scope: !318)
!343 = !DILocation(line: 43, column: 12, scope: !344)
!344 = distinct !DILexicalBlock(scope: !318, file: !19, line: 43, column: 5)
!345 = !DILocation(line: 43, column: 10, scope: !344)
!346 = !DILocation(line: 43, column: 17, scope: !347)
!347 = distinct !DILexicalBlock(scope: !344, file: !19, line: 43, column: 5)
!348 = !DILocation(line: 43, column: 19, scope: !347)
!349 = !DILocation(line: 43, column: 5, scope: !344)
!350 = !DILocation(line: 44, column: 9, scope: !351)
!351 = distinct !DILexicalBlock(scope: !347, file: !19, line: 43, column: 41)
!352 = !DILocation(line: 45, column: 5, scope: !351)
!353 = !DILocation(line: 43, column: 37, scope: !347)
!354 = !DILocation(line: 43, column: 5, scope: !347)
!355 = distinct !{!355, !349, !356, !219}
!356 = !DILocation(line: 45, column: 5, scope: !344)
!357 = !DILocation(line: 46, column: 1, scope: !318)
!358 = distinct !DISubprogram(name: "rec_seqlock_acquire", scope: !55, file: !55, line: 61, type: !359, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!359 = !DISubroutineType(types: !360)
!360 = !{null, !361, !6}
!361 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !110, size: 32)
!362 = !DILocalVariable(name: "l", arg: 1, scope: !358, file: !55, line: 61, type: !361)
!363 = !DILocation(line: 61, column: 1, scope: !358)
!364 = !DILocalVariable(name: "id", arg: 2, scope: !358, file: !55, line: 61, type: !6)
!365 = !DILocation(line: 61, column: 1, scope: !366)
!366 = distinct !DILexicalBlock(scope: !367, file: !55, line: 61, column: 1)
!367 = distinct !DILexicalBlock(scope: !358, file: !55, line: 61, column: 1)
!368 = !DILocation(line: 61, column: 1, scope: !367)
!369 = !DILocation(line: 61, column: 1, scope: !370)
!370 = distinct !DILexicalBlock(scope: !358, file: !55, line: 61, column: 1)
!371 = !DILocation(line: 61, column: 1, scope: !372)
!372 = distinct !DILexicalBlock(scope: !370, file: !55, line: 61, column: 1)
!373 = distinct !DISubprogram(name: "rec_seqlock_release", scope: !55, file: !55, line: 61, type: !374, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!374 = !DISubroutineType(types: !375)
!375 = !{null, !361}
!376 = !DILocalVariable(name: "l", arg: 1, scope: !373, file: !55, line: 61, type: !361)
!377 = !DILocation(line: 61, column: 1, scope: !373)
!378 = !DILocation(line: 61, column: 1, scope: !379)
!379 = distinct !DILexicalBlock(scope: !373, file: !55, line: 61, column: 1)
!380 = !DILocation(line: 61, column: 1, scope: !381)
!381 = distinct !DILexicalBlock(scope: !379, file: !55, line: 61, column: 1)
!382 = !DILocation(line: 61, column: 1, scope: !383)
!383 = distinct !DILexicalBlock(scope: !379, file: !55, line: 61, column: 1)
!384 = distinct !DISubprogram(name: "reader_cs", scope: !19, file: !19, line: 49, type: !141, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!385 = !DILocalVariable(name: "tid", arg: 1, scope: !384, file: !19, line: 49, type: !6)
!386 = !DILocation(line: 49, column: 21, scope: !384)
!387 = !DILocalVariable(name: "a", scope: !384, file: !19, line: 51, type: !6)
!388 = !DILocation(line: 51, column: 15, scope: !384)
!389 = !DILocalVariable(name: "b", scope: !384, file: !19, line: 52, type: !6)
!390 = !DILocation(line: 52, column: 15, scope: !384)
!391 = !DILocalVariable(name: "s", scope: !384, file: !19, line: 53, type: !392)
!392 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqvalue_t", file: !76, line: 28, baseType: !6)
!393 = !DILocation(line: 53, column: 16, scope: !384)
!394 = !DILocation(line: 55, column: 5, scope: !384)
!395 = !DILocalVariable(name: "__tmp", scope: !396, file: !19, line: 55, type: !397)
!396 = distinct !DILexicalBlock(scope: !384, file: !19, line: 55, column: 5)
!397 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !398)
!398 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!399 = !DILocation(line: 55, column: 5, scope: !396)
!400 = !DILocation(line: 55, column: 5, scope: !401)
!401 = distinct !DILexicalBlock(scope: !402, file: !19, line: 55, column: 5)
!402 = distinct !DILexicalBlock(scope: !396, file: !19, line: 55, column: 5)
!403 = !DILocation(line: 56, column: 13, scope: !404)
!404 = distinct !DILexicalBlock(scope: !402, file: !19, line: 55, column: 14)
!405 = !DILocation(line: 56, column: 11, scope: !404)
!406 = !DILocation(line: 57, column: 13, scope: !404)
!407 = !DILocation(line: 57, column: 11, scope: !404)
!408 = !DILocation(line: 58, column: 13, scope: !404)
!409 = !DILocation(line: 58, column: 11, scope: !404)
!410 = !DILocation(line: 60, column: 5, scope: !402)
!411 = !DILocation(line: 60, column: 5, scope: !396)
!412 = distinct !{!412, !399, !411, !219}
!413 = !DILocation(line: 62, column: 5, scope: !414)
!414 = distinct !DILexicalBlock(scope: !415, file: !19, line: 62, column: 5)
!415 = distinct !DILexicalBlock(scope: !384, file: !19, line: 62, column: 5)
!416 = !DILocation(line: 62, column: 5, scope: !415)
!417 = !DILocation(line: 63, column: 5, scope: !418)
!418 = distinct !DILexicalBlock(scope: !419, file: !19, line: 63, column: 5)
!419 = distinct !DILexicalBlock(scope: !384, file: !19, line: 63, column: 5)
!420 = !DILocation(line: 63, column: 5, scope: !419)
!421 = !DILocation(line: 64, column: 5, scope: !384)
!422 = !DILocation(line: 64, column: 5, scope: !423)
!423 = distinct !DILexicalBlock(scope: !384, file: !19, line: 64, column: 5)
!424 = !DILocation(line: 64, column: 5, scope: !425)
!425 = distinct !DILexicalBlock(scope: !423, file: !19, line: 64, column: 5)
!426 = !DILocation(line: 64, column: 5, scope: !427)
!427 = distinct !DILexicalBlock(scope: !425, file: !19, line: 64, column: 5)
!428 = !DILocation(line: 64, column: 5, scope: !429)
!429 = distinct !DILexicalBlock(scope: !427, file: !19, line: 64, column: 5)
!430 = !DILocation(line: 64, column: 5, scope: !431)
!431 = distinct !DILexicalBlock(scope: !429, file: !19, line: 64, column: 5)
!432 = !DILocation(line: 65, column: 1, scope: !384)
!433 = distinct !DISubprogram(name: "verification_loop_begin", scope: !434, file: !434, line: 160, type: !135, scopeLine: 161, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!434 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8acc7bed9ebbe74ee03a85269867f499")
!435 = !DILocation(line: 163, column: 1, scope: !433)
!436 = distinct !DISubprogram(name: "verification_spin_start", scope: !434, file: !434, line: 165, type: !135, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!437 = !DILocation(line: 168, column: 1, scope: !436)
!438 = distinct !DISubprogram(name: "rec_seqlock_rbegin", scope: !55, file: !55, line: 81, type: !439, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!439 = !DISubroutineType(types: !440)
!440 = !{!392, !361}
!441 = !DILocalVariable(name: "l", arg: 1, scope: !438, file: !55, line: 81, type: !361)
!442 = !DILocation(line: 81, column: 35, scope: !438)
!443 = !DILocation(line: 83, column: 28, scope: !438)
!444 = !DILocation(line: 83, column: 31, scope: !438)
!445 = !DILocation(line: 83, column: 12, scope: !438)
!446 = !DILocation(line: 83, column: 5, scope: !438)
!447 = distinct !DISubprogram(name: "rec_seqlock_rend", scope: !55, file: !55, line: 101, type: !448, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!448 = !DISubroutineType(types: !449)
!449 = !{!397, !361, !392}
!450 = !DILocalVariable(name: "l", arg: 1, scope: !447, file: !55, line: 101, type: !361)
!451 = !DILocation(line: 101, column: 33, scope: !447)
!452 = !DILocalVariable(name: "sv", arg: 2, scope: !447, file: !55, line: 101, type: !392)
!453 = !DILocation(line: 101, column: 47, scope: !447)
!454 = !DILocation(line: 103, column: 26, scope: !447)
!455 = !DILocation(line: 103, column: 29, scope: !447)
!456 = !DILocation(line: 103, column: 35, scope: !447)
!457 = !DILocation(line: 103, column: 12, scope: !447)
!458 = !DILocation(line: 103, column: 5, scope: !447)
!459 = distinct !DISubprogram(name: "verification_spin_end", scope: !434, file: !434, line: 170, type: !460, scopeLine: 171, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!460 = !DISubroutineType(types: !461)
!461 = !{null, !190}
!462 = !DILocalVariable(name: "v", arg: 1, scope: !459, file: !434, line: 170, type: !190)
!463 = !DILocation(line: 170, column: 27, scope: !459)
!464 = !DILocation(line: 173, column: 1, scope: !459)
!465 = distinct !DISubprogram(name: "rec_seqlock_init", scope: !55, file: !55, line: 61, type: !374, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!466 = !DILocalVariable(name: "l", arg: 1, scope: !465, file: !55, line: 61, type: !361)
!467 = !DILocation(line: 61, column: 1, scope: !465)
!468 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !469, file: !469, line: 193, type: !470, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!469 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!470 = !DISubroutineType(types: !471)
!471 = !{!6, !472}
!472 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !473, size: 32)
!473 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !118)
!474 = !DILocalVariable(name: "a", arg: 1, scope: !468, file: !469, line: 193, type: !472)
!475 = !DILocation(line: 193, column: 39, scope: !468)
!476 = !DILocation(line: 195, column: 5, scope: !468)
!477 = !{i64 2147946173}
!478 = !DILocalVariable(name: "tmp", scope: !468, file: !469, line: 196, type: !6)
!479 = !DILocation(line: 196, column: 15, scope: !468)
!480 = !DILocation(line: 196, column: 49, scope: !468)
!481 = !DILocation(line: 196, column: 52, scope: !468)
!482 = !DILocation(line: 196, column: 32, scope: !468)
!483 = !DILocation(line: 197, column: 5, scope: !468)
!484 = !{i64 2147946213}
!485 = !DILocation(line: 198, column: 12, scope: !468)
!486 = !DILocation(line: 198, column: 5, scope: !468)
!487 = distinct !DISubprogram(name: "seqlock_acquire", scope: !76, file: !76, line: 81, type: !488, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!488 = !DISubroutineType(types: !489)
!489 = !{null, !490}
!490 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !114, size: 32)
!491 = !DILocalVariable(name: "seq", arg: 1, scope: !487, file: !76, line: 81, type: !490)
!492 = !DILocation(line: 81, column: 28, scope: !487)
!493 = !DILocalVariable(name: "count", scope: !487, file: !76, line: 83, type: !392)
!494 = !DILocation(line: 83, column: 16, scope: !487)
!495 = !DILocalVariable(name: "o_count", scope: !487, file: !76, line: 84, type: !392)
!496 = !DILocation(line: 84, column: 16, scope: !487)
!497 = !DILocation(line: 86, column: 5, scope: !487)
!498 = !DILocation(line: 88, column: 37, scope: !499)
!499 = distinct !DILexicalBlock(scope: !487, file: !76, line: 86, column: 8)
!500 = !DILocation(line: 88, column: 17, scope: !499)
!501 = !DILocation(line: 88, column: 15, scope: !499)
!502 = !DILocation(line: 91, column: 42, scope: !499)
!503 = !DILocation(line: 91, column: 47, scope: !499)
!504 = !DILocation(line: 91, column: 57, scope: !499)
!505 = !DILocation(line: 91, column: 64, scope: !499)
!506 = !DILocation(line: 91, column: 70, scope: !499)
!507 = !DILocation(line: 91, column: 19, scope: !499)
!508 = !DILocation(line: 91, column: 17, scope: !499)
!509 = !DILocation(line: 94, column: 13, scope: !510)
!510 = distinct !DILexicalBlock(scope: !499, file: !76, line: 94, column: 13)
!511 = !DILocation(line: 94, column: 24, scope: !510)
!512 = !DILocation(line: 94, column: 21, scope: !510)
!513 = !DILocation(line: 94, column: 13, scope: !499)
!514 = !DILocation(line: 95, column: 13, scope: !515)
!515 = distinct !DILexicalBlock(scope: !510, file: !76, line: 94, column: 31)
!516 = !DILocation(line: 97, column: 5, scope: !499)
!517 = distinct !{!517, !497, !518}
!518 = !DILocation(line: 97, column: 18, scope: !487)
!519 = !DILocation(line: 99, column: 5, scope: !487)
!520 = !DILocation(line: 100, column: 1, scope: !487)
!521 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !469, file: !469, line: 441, type: !522, scopeLine: 442, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!522 = !DISubroutineType(types: !523)
!523 = !{null, !524, !6}
!524 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !118, size: 32)
!525 = !DILocalVariable(name: "a", arg: 1, scope: !521, file: !469, line: 441, type: !524)
!526 = !DILocation(line: 441, column: 34, scope: !521)
!527 = !DILocalVariable(name: "v", arg: 2, scope: !521, file: !469, line: 441, type: !6)
!528 = !DILocation(line: 441, column: 47, scope: !521)
!529 = !DILocation(line: 443, column: 5, scope: !521)
!530 = !{i64 2147947577}
!531 = !DILocation(line: 444, column: 23, scope: !521)
!532 = !DILocation(line: 444, column: 26, scope: !521)
!533 = !DILocation(line: 444, column: 30, scope: !521)
!534 = !DILocation(line: 444, column: 5, scope: !521)
!535 = !DILocation(line: 445, column: 5, scope: !521)
!536 = !{i64 2147947617}
!537 = !DILocation(line: 446, column: 1, scope: !521)
!538 = distinct !DISubprogram(name: "_seqlock_await_even", scope: !76, file: !76, line: 48, type: !539, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!539 = !DISubroutineType(types: !540)
!540 = !{!392, !490}
!541 = !DILocalVariable(name: "seq", arg: 1, scope: !538, file: !76, line: 48, type: !490)
!542 = !DILocation(line: 48, column: 32, scope: !538)
!543 = !DILocalVariable(name: "count", scope: !538, file: !76, line: 50, type: !392)
!544 = !DILocation(line: 50, column: 16, scope: !538)
!545 = !DILocation(line: 50, column: 44, scope: !538)
!546 = !DILocation(line: 50, column: 49, scope: !538)
!547 = !DILocation(line: 50, column: 24, scope: !538)
!548 = !DILocation(line: 51, column: 5, scope: !538)
!549 = !DILocation(line: 51, column: 12, scope: !538)
!550 = !DILocation(line: 52, column: 42, scope: !551)
!551 = distinct !DILexicalBlock(scope: !538, file: !76, line: 51, column: 28)
!552 = !DILocation(line: 52, column: 47, scope: !551)
!553 = !DILocation(line: 52, column: 57, scope: !551)
!554 = !DILocation(line: 52, column: 17, scope: !551)
!555 = !DILocation(line: 52, column: 15, scope: !551)
!556 = distinct !{!556, !548, !557, !219}
!557 = !DILocation(line: 53, column: 5, scope: !538)
!558 = !DILocation(line: 54, column: 5, scope: !559)
!559 = distinct !DILexicalBlock(scope: !560, file: !76, line: 54, column: 5)
!560 = distinct !DILexicalBlock(scope: !538, file: !76, line: 54, column: 5)
!561 = !DILocation(line: 54, column: 5, scope: !560)
!562 = !DILocation(line: 55, column: 12, scope: !538)
!563 = !DILocation(line: 55, column: 5, scope: !538)
!564 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !469, file: !469, line: 1083, type: !565, scopeLine: 1084, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!565 = !DISubroutineType(types: !566)
!566 = !{!6, !524, !6, !6}
!567 = !DILocalVariable(name: "a", arg: 1, scope: !564, file: !469, line: 1083, type: !524)
!568 = !DILocation(line: 1083, column: 36, scope: !564)
!569 = !DILocalVariable(name: "e", arg: 2, scope: !564, file: !469, line: 1083, type: !6)
!570 = !DILocation(line: 1083, column: 49, scope: !564)
!571 = !DILocalVariable(name: "v", arg: 3, scope: !564, file: !469, line: 1083, type: !6)
!572 = !DILocation(line: 1083, column: 62, scope: !564)
!573 = !DILocalVariable(name: "exp", scope: !564, file: !469, line: 1085, type: !6)
!574 = !DILocation(line: 1085, column: 15, scope: !564)
!575 = !DILocation(line: 1085, column: 32, scope: !564)
!576 = !DILocation(line: 1086, column: 5, scope: !564)
!577 = !{i64 2147950949}
!578 = !DILocation(line: 1087, column: 34, scope: !564)
!579 = !DILocation(line: 1087, column: 37, scope: !564)
!580 = !DILocation(line: 1087, column: 58, scope: !564)
!581 = !DILocation(line: 1087, column: 5, scope: !564)
!582 = !DILocation(line: 1089, column: 5, scope: !564)
!583 = !{i64 2147950991}
!584 = !DILocation(line: 1090, column: 12, scope: !564)
!585 = !DILocation(line: 1090, column: 5, scope: !564)
!586 = distinct !DISubprogram(name: "vatomic_fence_rel", scope: !469, file: !469, line: 49, type: !135, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!587 = !DILocation(line: 51, column: 5, scope: !586)
!588 = !{i64 2147945469}
!589 = !DILocation(line: 53, column: 5, scope: !586)
!590 = !DILocation(line: 55, column: 5, scope: !586)
!591 = !{i64 2147945509}
!592 = !DILocation(line: 56, column: 1, scope: !586)
!593 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !469, file: !469, line: 179, type: !470, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!594 = !DILocalVariable(name: "a", arg: 1, scope: !593, file: !469, line: 179, type: !472)
!595 = !DILocation(line: 179, column: 39, scope: !593)
!596 = !DILocation(line: 181, column: 5, scope: !593)
!597 = !{i64 2147946095}
!598 = !DILocalVariable(name: "tmp", scope: !593, file: !469, line: 182, type: !6)
!599 = !DILocation(line: 182, column: 15, scope: !593)
!600 = !DILocation(line: 182, column: 49, scope: !593)
!601 = !DILocation(line: 182, column: 52, scope: !593)
!602 = !DILocation(line: 182, column: 32, scope: !593)
!603 = !DILocation(line: 183, column: 5, scope: !593)
!604 = !{i64 2147946135}
!605 = !DILocation(line: 184, column: 12, scope: !593)
!606 = !DILocation(line: 184, column: 5, scope: !593)
!607 = distinct !DISubprogram(name: "vatomic32_await_neq_acq", scope: !608, file: !608, line: 4253, type: !609, scopeLine: 4254, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!608 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!609 = !DISubroutineType(types: !610)
!610 = !{!6, !472, !6}
!611 = !DILocalVariable(name: "a", arg: 1, scope: !607, file: !608, line: 4253, type: !472)
!612 = !DILocation(line: 4253, column: 44, scope: !607)
!613 = !DILocalVariable(name: "c", arg: 2, scope: !607, file: !608, line: 4253, type: !6)
!614 = !DILocation(line: 4253, column: 57, scope: !607)
!615 = !DILocalVariable(name: "cur", scope: !607, file: !608, line: 4255, type: !6)
!616 = !DILocation(line: 4255, column: 15, scope: !607)
!617 = !DILocalVariable(name: "tmp", scope: !618, file: !608, line: 4256, type: !190)
!618 = distinct !DILexicalBlock(scope: !607, file: !608, line: 4256, column: 5)
!619 = !DILocation(line: 4256, column: 5, scope: !618)
!620 = !DILocation(line: 4256, column: 5, scope: !621)
!621 = distinct !DILexicalBlock(scope: !618, file: !608, line: 4256, column: 5)
!622 = !DILocation(line: 4257, column: 9, scope: !623)
!623 = distinct !DILexicalBlock(scope: !621, file: !608, line: 4256, column: 59)
!624 = !DILocation(line: 4257, column: 9, scope: !625)
!625 = distinct !DILexicalBlock(scope: !623, file: !608, line: 4257, column: 9)
!626 = distinct !{!626, !619, !627, !219}
!627 = !DILocation(line: 4258, column: 5, scope: !618)
!628 = !DILocation(line: 4259, column: 12, scope: !607)
!629 = !DILocation(line: 4259, column: 5, scope: !607)
!630 = distinct !DISubprogram(name: "seqlock_release", scope: !76, file: !76, line: 113, type: !488, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!631 = !DILocalVariable(name: "seq", arg: 1, scope: !630, file: !76, line: 113, type: !490)
!632 = !DILocation(line: 113, column: 28, scope: !630)
!633 = !DILocalVariable(name: "cur_val", scope: !630, file: !76, line: 117, type: !392)
!634 = !DILocation(line: 117, column: 16, scope: !630)
!635 = !DILocation(line: 117, column: 46, scope: !630)
!636 = !DILocation(line: 117, column: 51, scope: !630)
!637 = !DILocation(line: 117, column: 26, scope: !630)
!638 = !DILocation(line: 118, column: 5, scope: !639)
!639 = distinct !DILexicalBlock(scope: !640, file: !76, line: 118, column: 5)
!640 = distinct !DILexicalBlock(scope: !630, file: !76, line: 118, column: 5)
!641 = !DILocation(line: 118, column: 5, scope: !640)
!642 = !DILocation(line: 119, column: 26, scope: !630)
!643 = !DILocation(line: 119, column: 31, scope: !630)
!644 = !DILocation(line: 119, column: 41, scope: !630)
!645 = !DILocation(line: 119, column: 49, scope: !630)
!646 = !DILocation(line: 119, column: 5, scope: !630)
!647 = !DILocation(line: 122, column: 1, scope: !630)
!648 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !469, file: !469, line: 428, type: !522, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!649 = !DILocalVariable(name: "a", arg: 1, scope: !648, file: !469, line: 428, type: !524)
!650 = !DILocation(line: 428, column: 34, scope: !648)
!651 = !DILocalVariable(name: "v", arg: 2, scope: !648, file: !469, line: 428, type: !6)
!652 = !DILocation(line: 428, column: 47, scope: !648)
!653 = !DILocation(line: 430, column: 5, scope: !648)
!654 = !{i64 2147947499}
!655 = !DILocation(line: 431, column: 23, scope: !648)
!656 = !DILocation(line: 431, column: 26, scope: !648)
!657 = !DILocation(line: 431, column: 30, scope: !648)
!658 = !DILocation(line: 431, column: 5, scope: !648)
!659 = !DILocation(line: 432, column: 5, scope: !648)
!660 = !{i64 2147947539}
!661 = !DILocation(line: 433, column: 1, scope: !648)
!662 = distinct !DISubprogram(name: "seqlock_rbegin", scope: !76, file: !76, line: 137, type: !539, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!663 = !DILocalVariable(name: "seq", arg: 1, scope: !662, file: !76, line: 137, type: !490)
!664 = !DILocation(line: 137, column: 27, scope: !662)
!665 = !DILocation(line: 139, column: 32, scope: !662)
!666 = !DILocation(line: 139, column: 12, scope: !662)
!667 = !DILocation(line: 139, column: 5, scope: !662)
!668 = distinct !DISubprogram(name: "seqlock_rend", scope: !76, file: !76, line: 154, type: !669, scopeLine: 155, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!669 = !DISubroutineType(types: !670)
!670 = !{!397, !490, !392}
!671 = !DILocalVariable(name: "seq", arg: 1, scope: !668, file: !76, line: 154, type: !490)
!672 = !DILocation(line: 154, column: 25, scope: !668)
!673 = !DILocalVariable(name: "sv", arg: 2, scope: !668, file: !76, line: 154, type: !392)
!674 = !DILocation(line: 154, column: 41, scope: !668)
!675 = !DILocation(line: 156, column: 5, scope: !676)
!676 = distinct !DILexicalBlock(scope: !677, file: !76, line: 156, column: 5)
!677 = distinct !DILexicalBlock(scope: !668, file: !76, line: 156, column: 5)
!678 = !DILocation(line: 156, column: 5, scope: !677)
!679 = !DILocation(line: 157, column: 5, scope: !668)
!680 = !DILocation(line: 160, column: 32, scope: !668)
!681 = !DILocation(line: 160, column: 37, scope: !668)
!682 = !DILocation(line: 160, column: 12, scope: !668)
!683 = !DILocation(line: 160, column: 50, scope: !668)
!684 = !DILocation(line: 160, column: 47, scope: !668)
!685 = !DILocation(line: 160, column: 5, scope: !668)
!686 = distinct !DISubprogram(name: "vatomic_fence_acq", scope: !469, file: !469, line: 34, type: !135, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!687 = !DILocation(line: 36, column: 5, scope: !686)
!688 = !{i64 2147945391}
!689 = !DILocation(line: 38, column: 5, scope: !686)
!690 = !DILocation(line: 40, column: 5, scope: !686)
!691 = !{i64 2147945431}
!692 = !DILocation(line: 41, column: 1, scope: !686)
!693 = distinct !DISubprogram(name: "seqlock_init", scope: !76, file: !76, line: 65, type: !488, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!694 = !DILocalVariable(name: "seq", arg: 1, scope: !693, file: !76, line: 65, type: !490)
!695 = !DILocation(line: 65, column: 25, scope: !693)
!696 = !DILocation(line: 67, column: 26, scope: !693)
!697 = !DILocation(line: 67, column: 31, scope: !693)
!698 = !DILocation(line: 67, column: 5, scope: !693)
!699 = !DILocation(line: 68, column: 1, scope: !693)
!700 = distinct !DISubprogram(name: "vatomic32_init", scope: !608, file: !608, line: 4190, type: !522, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!701 = !DILocalVariable(name: "a", arg: 1, scope: !700, file: !608, line: 4190, type: !524)
!702 = !DILocation(line: 4190, column: 29, scope: !700)
!703 = !DILocalVariable(name: "v", arg: 2, scope: !700, file: !608, line: 4190, type: !6)
!704 = !DILocation(line: 4190, column: 42, scope: !700)
!705 = !DILocation(line: 4192, column: 21, scope: !700)
!706 = !DILocation(line: 4192, column: 24, scope: !700)
!707 = !DILocation(line: 4192, column: 5, scope: !700)
!708 = !DILocation(line: 4193, column: 1, scope: !700)
!709 = distinct !DISubprogram(name: "vatomic32_write", scope: !469, file: !469, line: 415, type: !522, scopeLine: 416, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!710 = !DILocalVariable(name: "a", arg: 1, scope: !709, file: !469, line: 415, type: !524)
!711 = !DILocation(line: 415, column: 30, scope: !709)
!712 = !DILocalVariable(name: "v", arg: 2, scope: !709, file: !469, line: 415, type: !6)
!713 = !DILocation(line: 415, column: 43, scope: !709)
!714 = !DILocation(line: 417, column: 5, scope: !709)
!715 = !{i64 2147947421}
!716 = !DILocation(line: 418, column: 23, scope: !709)
!717 = !DILocation(line: 418, column: 26, scope: !709)
!718 = !DILocation(line: 418, column: 30, scope: !709)
!719 = !DILocation(line: 418, column: 5, scope: !709)
!720 = !DILocation(line: 419, column: 5, scope: !709)
!721 = !{i64 2147947461}
!722 = !DILocation(line: 420, column: 1, scope: !709)
