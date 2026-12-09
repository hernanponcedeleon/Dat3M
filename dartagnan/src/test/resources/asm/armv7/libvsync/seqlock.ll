; ModuleID = '/opt/libvsync/test/spinlock/seqlock.c'
source_filename = "/opt/libvsync/test/spinlock/seqlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.seqlock_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@lock = dso_local global %struct.seqlock_s zeroinitializer, align 4, !dbg !0
@g_cs_x = dso_local global i32 0, align 4, !dbg !49
@g_cs_y = dso_local global i32 0, align 4, !dbg !51
@.str = private unnamed_addr constant [7 x i8] c"a == b\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [38 x i8] c"/opt/libvsync/test/spinlock/seqlock.c\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !29
@.str.2 = private unnamed_addr constant [17 x i8] c"(((s)&1U) == 0U)\00", align 1, !dbg !35
@.str.3 = private unnamed_addr constant [7 x i8] c"x == y\00", align 1, !dbg !40
@__PRETTY_FUNCTION__.fini = private unnamed_addr constant [16 x i8] c"void fini(void)\00", align 1, !dbg !42
@.str.4 = private unnamed_addr constant [7 x i8] c"x == 2\00", align 1, !dbg !47
@.str.5 = private unnamed_addr constant [21 x i8] c"(((count)&1U) == 0U)\00", align 1, !dbg !53
@.str.6 = private unnamed_addr constant [47 x i8] c"/opt/libvsync/include/vsync/spinlock/seqlock.h\00", align 1, !dbg !59
@__PRETTY_FUNCTION__._seqlock_await_even = private unnamed_addr constant [44 x i8] c"seqvalue_t _seqlock_await_even(seqlock_t *)\00", align 1, !dbg !64
@.str.7 = private unnamed_addr constant [27 x i8] c"(cur_val & 0x1UL) == 0x1UL\00", align 1, !dbg !69
@__PRETTY_FUNCTION__.seqlock_release = private unnamed_addr constant [34 x i8] c"void seqlock_release(seqlock_t *)\00", align 1, !dbg !74
@.str.8 = private unnamed_addr constant [18 x i8] c"(((sv)&1U) == 0U)\00", align 1, !dbg !79
@__PRETTY_FUNCTION__.seqlock_rend = private unnamed_addr constant [46 x i8] c"vbool_t seqlock_rend(seqlock_t *, seqvalue_t)\00", align 1, !dbg !84

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !106 {
  ret void, !dbg !110
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !111 {
  ret void, !dbg !112
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !113 {
  ret void, !dbg !114
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !115 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !119, !DIExpression(), !120)
  br label %3, !dbg !121

3:                                                ; preds = %1
  br label %4, !dbg !122

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !124
  br label %6, !dbg !124

6:                                                ; preds = %4
  br label %7, !dbg !126

7:                                                ; preds = %6
  br label %8, !dbg !124

8:                                                ; preds = %7
  br label %9, !dbg !122

9:                                                ; preds = %8
  ret void, !dbg !128
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !129 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !130, !DIExpression(), !131)
  br label %3, !dbg !132

3:                                                ; preds = %1
  br label %4, !dbg !133

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !135
  br label %6, !dbg !135

6:                                                ; preds = %4
  br label %7, !dbg !137

7:                                                ; preds = %6
  br label %8, !dbg !135

8:                                                ; preds = %7
  br label %9, !dbg !133

9:                                                ; preds = %8
  ret void, !dbg !139
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !140 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !141, !DIExpression(), !142)
  br label %3, !dbg !143

3:                                                ; preds = %1
  br label %4, !dbg !144

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !146
  br label %6, !dbg !146

6:                                                ; preds = %4
  br label %7, !dbg !148

7:                                                ; preds = %6
  br label %8, !dbg !146

8:                                                ; preds = %7
  br label %9, !dbg !144

9:                                                ; preds = %8
  ret void, !dbg !150
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !151 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !152, !DIExpression(), !153)
  br label %3, !dbg !154

3:                                                ; preds = %1
  br label %4, !dbg !155

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !157
  br label %6, !dbg !157

6:                                                ; preds = %4
  br label %7, !dbg !159

7:                                                ; preds = %6
  br label %8, !dbg !157

8:                                                ; preds = %7
  br label %9, !dbg !155

9:                                                ; preds = %8
  ret void, !dbg !161
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !162 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !166, !DIExpression(), !173)
  call void @init(), !dbg !174
    #dbg_declare(ptr %3, !175, !DIExpression(), !177)
  store i32 0, ptr %3, align 4, !dbg !177
  br label %6, !dbg !178

6:                                                ; preds = %15, %0
  %7 = load i32, ptr %3, align 4, !dbg !179
  %8 = icmp ult i32 %7, 2, !dbg !181
  br i1 %8, label %9, label %18, !dbg !182

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4, !dbg !183
  %11 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %10, !dbg !185
  %12 = load i32, ptr %3, align 4, !dbg !186
  %13 = inttoptr i32 %12 to ptr, !dbg !187
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #4, !dbg !188
  br label %15, !dbg !189

15:                                               ; preds = %9
  %16 = load i32, ptr %3, align 4, !dbg !190
  %17 = add i32 %16, 1, !dbg !190
  store i32 %17, ptr %3, align 4, !dbg !190
  br label %6, !dbg !191, !llvm.loop !192

18:                                               ; preds = %6
    #dbg_declare(ptr %4, !195, !DIExpression(), !197)
  store i32 2, ptr %4, align 4, !dbg !197
  br label %19, !dbg !198

19:                                               ; preds = %28, %18
  %20 = load i32, ptr %4, align 4, !dbg !199
  %21 = icmp ult i32 %20, 4, !dbg !201
  br i1 %21, label %22, label %31, !dbg !202

22:                                               ; preds = %19
  %23 = load i32, ptr %4, align 4, !dbg !203
  %24 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %23, !dbg !205
  %25 = load i32, ptr %4, align 4, !dbg !206
  %26 = inttoptr i32 %25 to ptr, !dbg !207
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #4, !dbg !208
  br label %28, !dbg !209

28:                                               ; preds = %22
  %29 = load i32, ptr %4, align 4, !dbg !210
  %30 = add i32 %29, 1, !dbg !210
  store i32 %30, ptr %4, align 4, !dbg !210
  br label %19, !dbg !211, !llvm.loop !212

31:                                               ; preds = %19
  call void @post(), !dbg !214
    #dbg_declare(ptr %5, !215, !DIExpression(), !217)
  store i32 0, ptr %5, align 4, !dbg !217
  br label %32, !dbg !218

32:                                               ; preds = %40, %31
  %33 = load i32, ptr %5, align 4, !dbg !219
  %34 = icmp ult i32 %33, 4, !dbg !221
  br i1 %34, label %35, label %43, !dbg !222

35:                                               ; preds = %32
  %36 = load i32, ptr %5, align 4, !dbg !223
  %37 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %36, !dbg !225
  %38 = load i32, ptr %37, align 4, !dbg !225
  %39 = call i32 @pthread_join(i32 noundef %38, ptr noundef null), !dbg !226
  br label %40, !dbg !227

40:                                               ; preds = %35
  %41 = load i32, ptr %5, align 4, !dbg !228
  %42 = add i32 %41, 1, !dbg !228
  store i32 %42, ptr %5, align 4, !dbg !228
  br label %32, !dbg !229, !llvm.loop !230

43:                                               ; preds = %32
  call void @check(), !dbg !232
  call void @fini(), !dbg !233
  ret i32 0, !dbg !234
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal ptr @writer(ptr noundef %0) #0 !dbg !235 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !238, !DIExpression(), !239)
    #dbg_declare(ptr %3, !240, !DIExpression(), !241)
  %4 = load ptr, ptr %2, align 4, !dbg !242
  %5 = ptrtoint ptr %4 to i32, !dbg !243
  store i32 %5, ptr %3, align 4, !dbg !241
  %6 = load i32, ptr %3, align 4, !dbg !244
  call void @writer_acquire(i32 noundef %6), !dbg !245
  %7 = load i32, ptr %3, align 4, !dbg !246
  call void @writer_cs(i32 noundef %7), !dbg !247
  %8 = load i32, ptr %3, align 4, !dbg !248
  call void @writer_release(i32 noundef %8), !dbg !249
  ret ptr null, !dbg !250
}

; Function Attrs: noinline nounwind optnone
define internal ptr @reader(ptr noundef %0) #0 !dbg !251 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !252, !DIExpression(), !253)
    #dbg_declare(ptr %3, !254, !DIExpression(), !255)
  %4 = load ptr, ptr %2, align 4, !dbg !256
  %5 = ptrtoint ptr %4 to i32, !dbg !257
  store i32 %5, ptr %3, align 4, !dbg !255
  %6 = load i32, ptr %3, align 4, !dbg !258
  call void @reader_acquire(i32 noundef %6), !dbg !259
  %7 = load i32, ptr %3, align 4, !dbg !260
  call void @reader_cs(i32 noundef %7), !dbg !261
  %8 = load i32, ptr %3, align 4, !dbg !262
  call void @reader_release(i32 noundef %8), !dbg !263
  ret ptr null, !dbg !264
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !265 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
    #dbg_declare(ptr %1, !266, !DIExpression(), !267)
  %3 = load i32, ptr @g_cs_x, align 4, !dbg !268
  store i32 %3, ptr %1, align 4, !dbg !267
    #dbg_declare(ptr %2, !269, !DIExpression(), !270)
  %4 = load i32, ptr @g_cs_y, align 4, !dbg !271
  store i32 %4, ptr %2, align 4, !dbg !270
  %5 = load i32, ptr %1, align 4, !dbg !272
  %6 = load i32, ptr %2, align 4, !dbg !272
  %7 = icmp eq i32 %5, %6, !dbg !272
  br i1 %7, label %8, label %9, !dbg !275

8:                                                ; preds = %0
  br label %10, !dbg !275

9:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 55, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !272
  unreachable, !dbg !272

10:                                               ; preds = %8
  %11 = load i32, ptr %1, align 4, !dbg !276
  %12 = icmp eq i32 %11, 2, !dbg !276
  br i1 %12, label %13, label %14, !dbg !279

13:                                               ; preds = %10
  br label %15, !dbg !279

14:                                               ; preds = %10
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 56, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !276
  unreachable, !dbg !276

15:                                               ; preds = %13
  br label %16, !dbg !280

16:                                               ; preds = %15
  br label %17, !dbg !281

17:                                               ; preds = %16
  %18 = load i32, ptr %1, align 4, !dbg !283
  br label %19, !dbg !283

19:                                               ; preds = %17
  %20 = load i32, ptr %2, align 4, !dbg !285
  br label %21, !dbg !285

21:                                               ; preds = %19
  br label %22, !dbg !287

22:                                               ; preds = %21
  br label %23, !dbg !285

23:                                               ; preds = %22
  br label %24, !dbg !283

24:                                               ; preds = %23
  br label %25, !dbg !281

25:                                               ; preds = %24
  ret void, !dbg !289
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !290 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !291, !DIExpression(), !292)
  call void @seqlock_acquire(ptr noundef @lock), !dbg !293
  %3 = load i32, ptr @g_cs_x, align 4, !dbg !294
  %4 = add i32 %3, 1, !dbg !294
  store i32 %4, ptr @g_cs_x, align 4, !dbg !294
  %5 = load i32, ptr @g_cs_y, align 4, !dbg !295
  %6 = add i32 %5, 1, !dbg !295
  store i32 %6, ptr @g_cs_y, align 4, !dbg !295
  call void @seqlock_release(ptr noundef @lock), !dbg !296
  br label %7, !dbg !297

7:                                                ; preds = %1
  br label %8, !dbg !298

8:                                                ; preds = %7
  %9 = load i32, ptr %2, align 4, !dbg !300
  br label %10, !dbg !300

10:                                               ; preds = %8
  br label %11, !dbg !302

11:                                               ; preds = %10
  br label %12, !dbg !300

12:                                               ; preds = %11
  br label %13, !dbg !298

13:                                               ; preds = %12
  ret void, !dbg !304
}

; Function Attrs: noinline nounwind optnone
define internal void @seqlock_acquire(ptr noundef %0) #0 !dbg !305 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !309, !DIExpression(), !310)
    #dbg_declare(ptr %3, !311, !DIExpression(), !313)
  store i32 0, ptr %3, align 4, !dbg !313
    #dbg_declare(ptr %4, !314, !DIExpression(), !315)
  store i32 0, ptr %4, align 4, !dbg !315
  br label %5, !dbg !316

5:                                                ; preds = %19, %1
  %6 = load ptr, ptr %2, align 4, !dbg !317
  %7 = call i32 @_seqlock_await_even(ptr noundef %6), !dbg !319
  store i32 %7, ptr %3, align 4, !dbg !320
  %8 = load ptr, ptr %2, align 4, !dbg !321
  %9 = getelementptr inbounds %struct.seqlock_s, ptr %8, i32 0, i32 0, !dbg !322
  %10 = load i32, ptr %3, align 4, !dbg !323
  %11 = load i32, ptr %3, align 4, !dbg !324
  %12 = add i32 %11, 1, !dbg !325
  %13 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %9, i32 noundef %10, i32 noundef %12), !dbg !326
  store i32 %13, ptr %4, align 4, !dbg !327
  %14 = load i32, ptr %4, align 4, !dbg !328
  %15 = load i32, ptr %3, align 4, !dbg !330
  %16 = icmp eq i32 %14, %15, !dbg !331
  br i1 %16, label %17, label %18, !dbg !332

17:                                               ; preds = %5
  br label %20, !dbg !333

18:                                               ; preds = %5
  br label %19, !dbg !335

19:                                               ; preds = %18
  br i1 true, label %5, label %20, !dbg !335, !llvm.loop !336

20:                                               ; preds = %19, %17
  call void @vatomic_fence_rel(), !dbg !338
  ret void, !dbg !339
}

; Function Attrs: noinline nounwind optnone
define internal void @seqlock_release(ptr noundef %0) #0 !dbg !340 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !341, !DIExpression(), !342)
    #dbg_declare(ptr %3, !343, !DIExpression(), !344)
  %4 = load ptr, ptr %2, align 4, !dbg !345
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !346
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !347
  store i32 %6, ptr %3, align 4, !dbg !344
  %7 = load i32, ptr %3, align 4, !dbg !348
  %8 = and i32 %7, 1, !dbg !348
  %9 = icmp eq i32 %8, 1, !dbg !348
  br i1 %9, label %10, label %11, !dbg !351

10:                                               ; preds = %1
  br label %12, !dbg !351

11:                                               ; preds = %1
  call void @__assert_fail(ptr noundef @.str.7, ptr noundef @.str.6, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.seqlock_release) #5, !dbg !348
  unreachable, !dbg !348

12:                                               ; preds = %10
  %13 = load ptr, ptr %2, align 4, !dbg !352
  %14 = getelementptr inbounds %struct.seqlock_s, ptr %13, i32 0, i32 0, !dbg !353
  %15 = load i32, ptr %3, align 4, !dbg !354
  %16 = add i32 %15, 1, !dbg !355
  call void @vatomic32_write_rel(ptr noundef %14, i32 noundef %16), !dbg !356
  ret void, !dbg !357
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !358 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !359, !DIExpression(), !360)
    #dbg_declare(ptr %3, !361, !DIExpression(), !362)
  store i32 0, ptr %3, align 4, !dbg !362
    #dbg_declare(ptr %4, !363, !DIExpression(), !364)
  store i32 0, ptr %4, align 4, !dbg !364
    #dbg_declare(ptr %5, !365, !DIExpression(), !366)
  store i32 0, ptr %5, align 4, !dbg !366
  br label %6, !dbg !367

6:                                                ; preds = %10, %1
  %7 = call i32 @seqlock_rbegin(ptr noundef @lock), !dbg !368
  store i32 %7, ptr %5, align 4, !dbg !370
  %8 = load i32, ptr @g_cs_x, align 4, !dbg !371
  store i32 %8, ptr %3, align 4, !dbg !372
  %9 = load i32, ptr @g_cs_y, align 4, !dbg !373
  store i32 %9, ptr %4, align 4, !dbg !374
  br label %10, !dbg !375

10:                                               ; preds = %6
  %11 = load i32, ptr %5, align 4, !dbg !376
  %12 = call zeroext i1 @seqlock_rend(ptr noundef @lock, i32 noundef %11), !dbg !376
  %13 = xor i1 %12, true, !dbg !376
  br i1 %13, label %6, label %14, !dbg !375, !llvm.loop !377

14:                                               ; preds = %10
  %15 = load i32, ptr %3, align 4, !dbg !378
  %16 = load i32, ptr %4, align 4, !dbg !378
  %17 = icmp eq i32 %15, %16, !dbg !378
  br i1 %17, label %18, label %19, !dbg !381

18:                                               ; preds = %14
  br label %20, !dbg !381

19:                                               ; preds = %14
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 45, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !378
  unreachable, !dbg !378

20:                                               ; preds = %18
  %21 = load i32, ptr %5, align 4, !dbg !382
  %22 = and i32 %21, 1, !dbg !382
  %23 = icmp eq i32 %22, 0, !dbg !382
  br i1 %23, label %24, label %25, !dbg !385

24:                                               ; preds = %20
  br label %26, !dbg !385

25:                                               ; preds = %20
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 46, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !382
  unreachable, !dbg !382

26:                                               ; preds = %24
  br label %27, !dbg !386

27:                                               ; preds = %26
  br label %28, !dbg !387

28:                                               ; preds = %27
  %29 = load i32, ptr %2, align 4, !dbg !389
  br label %30, !dbg !389

30:                                               ; preds = %28
  %31 = load i32, ptr %3, align 4, !dbg !391
  br label %32, !dbg !391

32:                                               ; preds = %30
  %33 = load i32, ptr %4, align 4, !dbg !393
  br label %34, !dbg !393

34:                                               ; preds = %32
  br label %35, !dbg !395

35:                                               ; preds = %34
  br label %36, !dbg !393

36:                                               ; preds = %35
  br label %37, !dbg !391

37:                                               ; preds = %36
  br label %38, !dbg !389

38:                                               ; preds = %37
  br label %39, !dbg !387

39:                                               ; preds = %38
  ret void, !dbg !397
}

; Function Attrs: noinline nounwind optnone
define internal i32 @seqlock_rbegin(ptr noundef %0) #0 !dbg !398 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !401, !DIExpression(), !402)
  %3 = load ptr, ptr %2, align 4, !dbg !403
  %4 = call i32 @_seqlock_await_even(ptr noundef %3), !dbg !404
  ret i32 %4, !dbg !405
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @seqlock_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !406 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !411, !DIExpression(), !412)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !413, !DIExpression(), !414)
  %5 = load i32, ptr %4, align 4, !dbg !415
  %6 = and i32 %5, 1, !dbg !415
  %7 = icmp eq i32 %6, 0, !dbg !415
  br i1 %7, label %8, label %9, !dbg !418

8:                                                ; preds = %2
  br label %10, !dbg !418

9:                                                ; preds = %2
  call void @__assert_fail(ptr noundef @.str.8, ptr noundef @.str.6, i32 noundef 156, ptr noundef @__PRETTY_FUNCTION__.seqlock_rend) #5, !dbg !415
  unreachable, !dbg !415

10:                                               ; preds = %8
  call void @vatomic_fence_acq(), !dbg !419
  %11 = load ptr, ptr %3, align 4, !dbg !420
  %12 = getelementptr inbounds %struct.seqlock_s, ptr %11, i32 0, i32 0, !dbg !421
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12), !dbg !422
  %14 = load i32, ptr %4, align 4, !dbg !423
  %15 = icmp eq i32 %13, %14, !dbg !424
  ret i1 %15, !dbg !425
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @_seqlock_await_even(ptr noundef %0) #0 !dbg !426 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !427, !DIExpression(), !428)
    #dbg_declare(ptr %3, !429, !DIExpression(), !430)
  %4 = load ptr, ptr %2, align 4, !dbg !431
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !432
  %6 = call i32 @vatomic32_read_acq(ptr noundef %5), !dbg !433
  store i32 %6, ptr %3, align 4, !dbg !430
  br label %7, !dbg !434

7:                                                ; preds = %11, %1
  %8 = load i32, ptr %3, align 4, !dbg !435
  %9 = and i32 %8, 1, !dbg !435
  %10 = icmp eq i32 %9, 1, !dbg !435
  br i1 %10, label %11, label %16, !dbg !434

11:                                               ; preds = %7
  %12 = load ptr, ptr %2, align 4, !dbg !436
  %13 = getelementptr inbounds %struct.seqlock_s, ptr %12, i32 0, i32 0, !dbg !438
  %14 = load i32, ptr %3, align 4, !dbg !439
  %15 = call i32 @vatomic32_await_neq_acq(ptr noundef %13, i32 noundef %14), !dbg !440
  store i32 %15, ptr %3, align 4, !dbg !441
  br label %7, !dbg !434, !llvm.loop !442

16:                                               ; preds = %7
  %17 = load i32, ptr %3, align 4, !dbg !444
  %18 = and i32 %17, 1, !dbg !444
  %19 = icmp eq i32 %18, 0, !dbg !444
  br i1 %19, label %20, label %21, !dbg !447

20:                                               ; preds = %16
  br label %22, !dbg !447

21:                                               ; preds = %16
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.6, i32 noundef 54, ptr noundef @__PRETTY_FUNCTION__._seqlock_await_even) #5, !dbg !444
  unreachable, !dbg !444

22:                                               ; preds = %20
  %23 = load i32, ptr %3, align 4, !dbg !448
  ret i32 %23, !dbg !449
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !450 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !455, !DIExpression(), !456)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !457, !DIExpression(), !458)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !459, !DIExpression(), !460)
    #dbg_declare(ptr %7, !461, !DIExpression(), !462)
    #dbg_declare(ptr %8, !463, !DIExpression(), !464)
  %9 = load i32, ptr %6, align 4, !dbg !465
  %10 = load i32, ptr %5, align 4, !dbg !466
  %11 = load ptr, ptr %4, align 4, !dbg !467
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !468
  %13 = call { i32, i32 } asm sideeffect " \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0Admb ish \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #4, !dbg !469, !srcloc !470
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !469
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !469
  store i32 %14, ptr %7, align 4, !dbg !469
  store i32 %15, ptr %8, align 4, !dbg !469
  %16 = load i32, ptr %7, align 4, !dbg !471
  ret i32 %16, !dbg !472
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_rel() #0 !dbg !473 {
  call void asm sideeffect "dmb ish", "~{memory}"() #4, !dbg !474, !srcloc !475
  ret void, !dbg !476
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !477 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !482, !DIExpression(), !483)
    #dbg_declare(ptr %3, !484, !DIExpression(), !485)
  %4 = load ptr, ptr %2, align 4, !dbg !486
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !487
  %6 = call i32 asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #4, !dbg !488, !srcloc !489
  store i32 %6, ptr %3, align 4, !dbg !488
  %7 = load i32, ptr %3, align 4, !dbg !490
  ret i32 %7, !dbg !491
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !492 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !496, !DIExpression(), !497)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !498, !DIExpression(), !499)
    #dbg_declare(ptr %5, !500, !DIExpression(), !501)
  store i32 0, ptr %5, align 4, !dbg !501
  br label %6, !dbg !502

6:                                                ; preds = %12, %2
  %7 = load ptr, ptr %3, align 4, !dbg !502
  %8 = call i32 @vatomic32_read_acq(ptr noundef %7), !dbg !502
  store i32 %8, ptr %5, align 4, !dbg !502
  %9 = load i32, ptr %5, align 4, !dbg !502
  %10 = load i32, ptr %4, align 4, !dbg !502
  %11 = icmp eq i32 %9, %10, !dbg !502
  br i1 %11, label %12, label %13, !dbg !502

12:                                               ; preds = %6
  call void asm sideeffect "yield", "~{memory}"() #4, !dbg !503, !srcloc !505
  br label %6, !dbg !502, !llvm.loop !506

13:                                               ; preds = %6
  %14 = load i32, ptr %5, align 4, !dbg !508
  ret i32 %14, !dbg !509
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !510 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !511, !DIExpression(), !512)
    #dbg_declare(ptr %3, !513, !DIExpression(), !514)
  %4 = load ptr, ptr %2, align 4, !dbg !515
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !516
  %6 = call i32 asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #4, !dbg !517, !srcloc !518
  store i32 %6, ptr %3, align 4, !dbg !517
  %7 = load i32, ptr %3, align 4, !dbg !519
  ret i32 %7, !dbg !520
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !521 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !524, !DIExpression(), !525)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !526, !DIExpression(), !527)
  %5 = load i32, ptr %4, align 4, !dbg !528
  %6 = load ptr, ptr %3, align 4, !dbg !529
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !530
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #4, !dbg !531, !srcloc !532
  ret void, !dbg !533
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_acq() #0 !dbg !534 {
  call void asm sideeffect "dmb ish", "~{memory}"() #4, !dbg !535, !srcloc !536
  ret void, !dbg !537
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { nounwind }
attributes #5 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!98, !99, !100, !101, !102, !103, !104}
!llvm.ident = !{!105}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !19, line: 16, type: !89, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/seqlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "fe4d4b53ee3a26d2d053954e6ad9dee4")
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
!16 = !{!0, !17, !24, !29, !35, !40, !42, !47, !49, !51, !53, !59, !64, !69, !74, !79, !84}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 45, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "libvsync/test/spinlock/seqlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "fe4d4b53ee3a26d2d053954e6ad9dee4")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 56, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 7)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 45, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 304, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 38)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 45, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 208, elements: !33)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !{!34}
!34 = !DISubrange(count: 26)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !19, line: 46, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 136, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 17)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !19, line: 55, type: !20, isLocal: true, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !19, line: 55, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 128, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 16)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !19, line: 56, type: !20, isLocal: true, isDefinition: true)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 18, type: !6, isLocal: false, isDefinition: true)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 19, type: !6, isLocal: false, isDefinition: true)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !55, line: 54, type: !56, isLocal: true, isDefinition: true)
!55 = !DIFile(filename: "libvsync/include/vsync/spinlock/seqlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e17cc65a7830dd6905be4bcf167f24d7")
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 168, elements: !57)
!57 = !{!58}
!58 = !DISubrange(count: 21)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !55, line: 54, type: !61, isLocal: true, isDefinition: true)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 376, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 47)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(scope: null, file: !55, line: 54, type: !66, isLocal: true, isDefinition: true)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 352, elements: !67)
!67 = !{!68}
!68 = !DISubrange(count: 44)
!69 = !DIGlobalVariableExpression(var: !70, expr: !DIExpression())
!70 = distinct !DIGlobalVariable(scope: null, file: !55, line: 118, type: !71, isLocal: true, isDefinition: true)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 216, elements: !72)
!72 = !{!73}
!73 = !DISubrange(count: 27)
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(scope: null, file: !55, line: 118, type: !76, isLocal: true, isDefinition: true)
!76 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 272, elements: !77)
!77 = !{!78}
!78 = !DISubrange(count: 34)
!79 = !DIGlobalVariableExpression(var: !80, expr: !DIExpression())
!80 = distinct !DIGlobalVariable(scope: null, file: !55, line: 156, type: !81, isLocal: true, isDefinition: true)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 144, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 18)
!84 = !DIGlobalVariableExpression(var: !85, expr: !DIExpression())
!85 = distinct !DIGlobalVariable(scope: null, file: !55, line: 156, type: !86, isLocal: true, isDefinition: true)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 368, elements: !87)
!87 = !{!88}
!88 = !DISubrange(count: 46)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqlock_t", file: !55, line: 33, baseType: !90)
!90 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seqlock_s", file: !55, line: 30, size: 32, elements: !91)
!91 = !{!92}
!92 = !DIDerivedType(tag: DW_TAG_member, name: "seqcount", scope: !90, file: !55, line: 32, baseType: !93, size: 32, align: 32)
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !94, line: 35, baseType: !95)
!94 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!95 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !94, line: 33, size: 32, align: 32, elements: !96)
!96 = !{!97}
!97 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !95, file: !94, line: 34, baseType: !6, size: 32)
!98 = !{i32 7, !"Dwarf Version", i32 5}
!99 = !{i32 2, !"Debug Info Version", i32 3}
!100 = !{i32 1, !"wchar_size", i32 4}
!101 = !{i32 1, !"min_enum_size", i32 4}
!102 = !{i32 8, !"PIC Level", i32 2}
!103 = !{i32 7, !"PIE Level", i32 2}
!104 = !{i32 7, !"frame-pointer", i32 2}
!105 = !{!"Debian clang version 19.1.7 (3+b1)"}
!106 = distinct !DISubprogram(name: "init", scope: !107, file: !107, line: 59, type: !108, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!107 = !DIFile(filename: "libvsync/test/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "90c8963b4d7f6f3d010798e5c37e672f")
!108 = !DISubroutineType(types: !109)
!109 = !{null}
!110 = !DILocation(line: 61, column: 1, scope: !106)
!111 = distinct !DISubprogram(name: "post", scope: !107, file: !107, line: 68, type: !108, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!112 = !DILocation(line: 70, column: 1, scope: !111)
!113 = distinct !DISubprogram(name: "check", scope: !107, file: !107, line: 86, type: !108, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!114 = !DILocation(line: 88, column: 1, scope: !113)
!115 = distinct !DISubprogram(name: "writer_acquire", scope: !107, file: !107, line: 90, type: !116, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!116 = !DISubroutineType(types: !117)
!117 = !{null, !6}
!118 = !{}
!119 = !DILocalVariable(name: "tid", arg: 1, scope: !115, file: !107, line: 90, type: !6)
!120 = !DILocation(line: 90, column: 26, scope: !115)
!121 = !DILocation(line: 92, column: 5, scope: !115)
!122 = !DILocation(line: 92, column: 5, scope: !123)
!123 = distinct !DILexicalBlock(scope: !115, file: !107, line: 92, column: 5)
!124 = !DILocation(line: 92, column: 5, scope: !125)
!125 = distinct !DILexicalBlock(scope: !123, file: !107, line: 92, column: 5)
!126 = !DILocation(line: 92, column: 5, scope: !127)
!127 = distinct !DILexicalBlock(scope: !125, file: !107, line: 92, column: 5)
!128 = !DILocation(line: 93, column: 1, scope: !115)
!129 = distinct !DISubprogram(name: "writer_release", scope: !107, file: !107, line: 95, type: !116, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!130 = !DILocalVariable(name: "tid", arg: 1, scope: !129, file: !107, line: 95, type: !6)
!131 = !DILocation(line: 95, column: 26, scope: !129)
!132 = !DILocation(line: 97, column: 5, scope: !129)
!133 = !DILocation(line: 97, column: 5, scope: !134)
!134 = distinct !DILexicalBlock(scope: !129, file: !107, line: 97, column: 5)
!135 = !DILocation(line: 97, column: 5, scope: !136)
!136 = distinct !DILexicalBlock(scope: !134, file: !107, line: 97, column: 5)
!137 = !DILocation(line: 97, column: 5, scope: !138)
!138 = distinct !DILexicalBlock(scope: !136, file: !107, line: 97, column: 5)
!139 = !DILocation(line: 98, column: 1, scope: !129)
!140 = distinct !DISubprogram(name: "reader_acquire", scope: !107, file: !107, line: 100, type: !116, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!141 = !DILocalVariable(name: "tid", arg: 1, scope: !140, file: !107, line: 100, type: !6)
!142 = !DILocation(line: 100, column: 26, scope: !140)
!143 = !DILocation(line: 102, column: 5, scope: !140)
!144 = !DILocation(line: 102, column: 5, scope: !145)
!145 = distinct !DILexicalBlock(scope: !140, file: !107, line: 102, column: 5)
!146 = !DILocation(line: 102, column: 5, scope: !147)
!147 = distinct !DILexicalBlock(scope: !145, file: !107, line: 102, column: 5)
!148 = !DILocation(line: 102, column: 5, scope: !149)
!149 = distinct !DILexicalBlock(scope: !147, file: !107, line: 102, column: 5)
!150 = !DILocation(line: 103, column: 1, scope: !140)
!151 = distinct !DISubprogram(name: "reader_release", scope: !107, file: !107, line: 105, type: !116, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!152 = !DILocalVariable(name: "tid", arg: 1, scope: !151, file: !107, line: 105, type: !6)
!153 = !DILocation(line: 105, column: 26, scope: !151)
!154 = !DILocation(line: 107, column: 5, scope: !151)
!155 = !DILocation(line: 107, column: 5, scope: !156)
!156 = distinct !DILexicalBlock(scope: !151, file: !107, line: 107, column: 5)
!157 = !DILocation(line: 107, column: 5, scope: !158)
!158 = distinct !DILexicalBlock(scope: !156, file: !107, line: 107, column: 5)
!159 = !DILocation(line: 107, column: 5, scope: !160)
!160 = distinct !DILexicalBlock(scope: !158, file: !107, line: 107, column: 5)
!161 = !DILocation(line: 108, column: 1, scope: !151)
!162 = distinct !DISubprogram(name: "main", scope: !107, file: !107, line: 162, type: !163, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!163 = !DISubroutineType(types: !164)
!164 = !{!165}
!165 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!166 = !DILocalVariable(name: "t", scope: !162, file: !107, line: 164, type: !167)
!167 = !DICompositeType(tag: DW_TAG_array_type, baseType: !168, size: 128, elements: !171)
!168 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !169, line: 27, baseType: !170)
!169 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!170 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!171 = !{!172}
!172 = !DISubrange(count: 4)
!173 = !DILocation(line: 164, column: 15, scope: !162)
!174 = !DILocation(line: 171, column: 5, scope: !162)
!175 = !DILocalVariable(name: "i", scope: !176, file: !107, line: 173, type: !13)
!176 = distinct !DILexicalBlock(scope: !162, file: !107, line: 173, column: 5)
!177 = !DILocation(line: 173, column: 21, scope: !176)
!178 = !DILocation(line: 173, column: 10, scope: !176)
!179 = !DILocation(line: 173, column: 28, scope: !180)
!180 = distinct !DILexicalBlock(scope: !176, file: !107, line: 173, column: 5)
!181 = !DILocation(line: 173, column: 30, scope: !180)
!182 = !DILocation(line: 173, column: 5, scope: !176)
!183 = !DILocation(line: 174, column: 33, scope: !184)
!184 = distinct !DILexicalBlock(scope: !180, file: !107, line: 173, column: 47)
!185 = !DILocation(line: 174, column: 31, scope: !184)
!186 = !DILocation(line: 174, column: 56, scope: !184)
!187 = !DILocation(line: 174, column: 48, scope: !184)
!188 = !DILocation(line: 174, column: 15, scope: !184)
!189 = !DILocation(line: 175, column: 5, scope: !184)
!190 = !DILocation(line: 173, column: 43, scope: !180)
!191 = !DILocation(line: 173, column: 5, scope: !180)
!192 = distinct !{!192, !182, !193, !194}
!193 = !DILocation(line: 175, column: 5, scope: !176)
!194 = !{!"llvm.loop.mustprogress"}
!195 = !DILocalVariable(name: "i", scope: !196, file: !107, line: 177, type: !13)
!196 = distinct !DILexicalBlock(scope: !162, file: !107, line: 177, column: 5)
!197 = !DILocation(line: 177, column: 21, scope: !196)
!198 = !DILocation(line: 177, column: 10, scope: !196)
!199 = !DILocation(line: 177, column: 35, scope: !200)
!200 = distinct !DILexicalBlock(scope: !196, file: !107, line: 177, column: 5)
!201 = !DILocation(line: 177, column: 37, scope: !200)
!202 = !DILocation(line: 177, column: 5, scope: !196)
!203 = !DILocation(line: 178, column: 33, scope: !204)
!204 = distinct !DILexicalBlock(scope: !200, file: !107, line: 177, column: 54)
!205 = !DILocation(line: 178, column: 31, scope: !204)
!206 = !DILocation(line: 178, column: 56, scope: !204)
!207 = !DILocation(line: 178, column: 48, scope: !204)
!208 = !DILocation(line: 178, column: 15, scope: !204)
!209 = !DILocation(line: 179, column: 5, scope: !204)
!210 = !DILocation(line: 177, column: 50, scope: !200)
!211 = !DILocation(line: 177, column: 5, scope: !200)
!212 = distinct !{!212, !202, !213, !194}
!213 = !DILocation(line: 179, column: 5, scope: !196)
!214 = !DILocation(line: 181, column: 5, scope: !162)
!215 = !DILocalVariable(name: "i", scope: !216, file: !107, line: 183, type: !13)
!216 = distinct !DILexicalBlock(scope: !162, file: !107, line: 183, column: 5)
!217 = !DILocation(line: 183, column: 21, scope: !216)
!218 = !DILocation(line: 183, column: 10, scope: !216)
!219 = !DILocation(line: 183, column: 28, scope: !220)
!220 = distinct !DILexicalBlock(scope: !216, file: !107, line: 183, column: 5)
!221 = !DILocation(line: 183, column: 30, scope: !220)
!222 = !DILocation(line: 183, column: 5, scope: !216)
!223 = !DILocation(line: 184, column: 30, scope: !224)
!224 = distinct !DILexicalBlock(scope: !220, file: !107, line: 183, column: 47)
!225 = !DILocation(line: 184, column: 28, scope: !224)
!226 = !DILocation(line: 184, column: 15, scope: !224)
!227 = !DILocation(line: 185, column: 5, scope: !224)
!228 = !DILocation(line: 183, column: 43, scope: !220)
!229 = !DILocation(line: 183, column: 5, scope: !220)
!230 = distinct !{!230, !222, !231, !194}
!231 = !DILocation(line: 185, column: 5, scope: !216)
!232 = !DILocation(line: 192, column: 5, scope: !162)
!233 = !DILocation(line: 193, column: 5, scope: !162)
!234 = !DILocation(line: 195, column: 5, scope: !162)
!235 = distinct !DISubprogram(name: "writer", scope: !107, file: !107, line: 141, type: !236, scopeLine: 142, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!236 = !DISubroutineType(types: !237)
!237 = !{!5, !5}
!238 = !DILocalVariable(name: "arg", arg: 1, scope: !235, file: !107, line: 141, type: !5)
!239 = !DILocation(line: 141, column: 14, scope: !235)
!240 = !DILocalVariable(name: "tid", scope: !235, file: !107, line: 143, type: !6)
!241 = !DILocation(line: 143, column: 15, scope: !235)
!242 = !DILocation(line: 143, column: 44, scope: !235)
!243 = !DILocation(line: 143, column: 32, scope: !235)
!244 = !DILocation(line: 144, column: 20, scope: !235)
!245 = !DILocation(line: 144, column: 5, scope: !235)
!246 = !DILocation(line: 145, column: 15, scope: !235)
!247 = !DILocation(line: 145, column: 5, scope: !235)
!248 = !DILocation(line: 146, column: 20, scope: !235)
!249 = !DILocation(line: 146, column: 5, scope: !235)
!250 = !DILocation(line: 147, column: 5, scope: !235)
!251 = distinct !DISubprogram(name: "reader", scope: !107, file: !107, line: 151, type: !236, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!252 = !DILocalVariable(name: "arg", arg: 1, scope: !251, file: !107, line: 151, type: !5)
!253 = !DILocation(line: 151, column: 14, scope: !251)
!254 = !DILocalVariable(name: "tid", scope: !251, file: !107, line: 153, type: !6)
!255 = !DILocation(line: 153, column: 15, scope: !251)
!256 = !DILocation(line: 153, column: 44, scope: !251)
!257 = !DILocation(line: 153, column: 32, scope: !251)
!258 = !DILocation(line: 154, column: 20, scope: !251)
!259 = !DILocation(line: 154, column: 5, scope: !251)
!260 = !DILocation(line: 155, column: 15, scope: !251)
!261 = !DILocation(line: 155, column: 5, scope: !251)
!262 = !DILocation(line: 156, column: 20, scope: !251)
!263 = !DILocation(line: 156, column: 5, scope: !251)
!264 = !DILocation(line: 158, column: 5, scope: !251)
!265 = distinct !DISubprogram(name: "fini", scope: !19, file: !19, line: 51, type: !108, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!266 = !DILocalVariable(name: "x", scope: !265, file: !19, line: 53, type: !6)
!267 = !DILocation(line: 53, column: 15, scope: !265)
!268 = !DILocation(line: 53, column: 19, scope: !265)
!269 = !DILocalVariable(name: "y", scope: !265, file: !19, line: 54, type: !6)
!270 = !DILocation(line: 54, column: 15, scope: !265)
!271 = !DILocation(line: 54, column: 19, scope: !265)
!272 = !DILocation(line: 55, column: 5, scope: !273)
!273 = distinct !DILexicalBlock(scope: !274, file: !19, line: 55, column: 5)
!274 = distinct !DILexicalBlock(scope: !265, file: !19, line: 55, column: 5)
!275 = !DILocation(line: 55, column: 5, scope: !274)
!276 = !DILocation(line: 56, column: 5, scope: !277)
!277 = distinct !DILexicalBlock(scope: !278, file: !19, line: 56, column: 5)
!278 = distinct !DILexicalBlock(scope: !265, file: !19, line: 56, column: 5)
!279 = !DILocation(line: 56, column: 5, scope: !278)
!280 = !DILocation(line: 57, column: 5, scope: !265)
!281 = !DILocation(line: 57, column: 5, scope: !282)
!282 = distinct !DILexicalBlock(scope: !265, file: !19, line: 57, column: 5)
!283 = !DILocation(line: 57, column: 5, scope: !284)
!284 = distinct !DILexicalBlock(scope: !282, file: !19, line: 57, column: 5)
!285 = !DILocation(line: 57, column: 5, scope: !286)
!286 = distinct !DILexicalBlock(scope: !284, file: !19, line: 57, column: 5)
!287 = !DILocation(line: 57, column: 5, scope: !288)
!288 = distinct !DILexicalBlock(scope: !286, file: !19, line: 57, column: 5)
!289 = !DILocation(line: 58, column: 1, scope: !265)
!290 = distinct !DISubprogram(name: "writer_cs", scope: !19, file: !19, line: 22, type: !116, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!291 = !DILocalVariable(name: "tid", arg: 1, scope: !290, file: !19, line: 22, type: !6)
!292 = !DILocation(line: 22, column: 21, scope: !290)
!293 = !DILocation(line: 24, column: 5, scope: !290)
!294 = !DILocation(line: 25, column: 11, scope: !290)
!295 = !DILocation(line: 26, column: 11, scope: !290)
!296 = !DILocation(line: 27, column: 5, scope: !290)
!297 = !DILocation(line: 28, column: 5, scope: !290)
!298 = !DILocation(line: 28, column: 5, scope: !299)
!299 = distinct !DILexicalBlock(scope: !290, file: !19, line: 28, column: 5)
!300 = !DILocation(line: 28, column: 5, scope: !301)
!301 = distinct !DILexicalBlock(scope: !299, file: !19, line: 28, column: 5)
!302 = !DILocation(line: 28, column: 5, scope: !303)
!303 = distinct !DILexicalBlock(scope: !301, file: !19, line: 28, column: 5)
!304 = !DILocation(line: 29, column: 1, scope: !290)
!305 = distinct !DISubprogram(name: "seqlock_acquire", scope: !55, file: !55, line: 81, type: !306, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!306 = !DISubroutineType(types: !307)
!307 = !{null, !308}
!308 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !89, size: 32)
!309 = !DILocalVariable(name: "seq", arg: 1, scope: !305, file: !55, line: 81, type: !308)
!310 = !DILocation(line: 81, column: 28, scope: !305)
!311 = !DILocalVariable(name: "count", scope: !305, file: !55, line: 83, type: !312)
!312 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqvalue_t", file: !55, line: 28, baseType: !6)
!313 = !DILocation(line: 83, column: 16, scope: !305)
!314 = !DILocalVariable(name: "o_count", scope: !305, file: !55, line: 84, type: !312)
!315 = !DILocation(line: 84, column: 16, scope: !305)
!316 = !DILocation(line: 86, column: 5, scope: !305)
!317 = !DILocation(line: 88, column: 37, scope: !318)
!318 = distinct !DILexicalBlock(scope: !305, file: !55, line: 86, column: 8)
!319 = !DILocation(line: 88, column: 17, scope: !318)
!320 = !DILocation(line: 88, column: 15, scope: !318)
!321 = !DILocation(line: 91, column: 42, scope: !318)
!322 = !DILocation(line: 91, column: 47, scope: !318)
!323 = !DILocation(line: 91, column: 57, scope: !318)
!324 = !DILocation(line: 91, column: 64, scope: !318)
!325 = !DILocation(line: 91, column: 70, scope: !318)
!326 = !DILocation(line: 91, column: 19, scope: !318)
!327 = !DILocation(line: 91, column: 17, scope: !318)
!328 = !DILocation(line: 94, column: 13, scope: !329)
!329 = distinct !DILexicalBlock(scope: !318, file: !55, line: 94, column: 13)
!330 = !DILocation(line: 94, column: 24, scope: !329)
!331 = !DILocation(line: 94, column: 21, scope: !329)
!332 = !DILocation(line: 94, column: 13, scope: !318)
!333 = !DILocation(line: 95, column: 13, scope: !334)
!334 = distinct !DILexicalBlock(scope: !329, file: !55, line: 94, column: 31)
!335 = !DILocation(line: 97, column: 5, scope: !318)
!336 = distinct !{!336, !316, !337}
!337 = !DILocation(line: 97, column: 18, scope: !305)
!338 = !DILocation(line: 99, column: 5, scope: !305)
!339 = !DILocation(line: 100, column: 1, scope: !305)
!340 = distinct !DISubprogram(name: "seqlock_release", scope: !55, file: !55, line: 113, type: !306, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!341 = !DILocalVariable(name: "seq", arg: 1, scope: !340, file: !55, line: 113, type: !308)
!342 = !DILocation(line: 113, column: 28, scope: !340)
!343 = !DILocalVariable(name: "cur_val", scope: !340, file: !55, line: 117, type: !312)
!344 = !DILocation(line: 117, column: 16, scope: !340)
!345 = !DILocation(line: 117, column: 46, scope: !340)
!346 = !DILocation(line: 117, column: 51, scope: !340)
!347 = !DILocation(line: 117, column: 26, scope: !340)
!348 = !DILocation(line: 118, column: 5, scope: !349)
!349 = distinct !DILexicalBlock(scope: !350, file: !55, line: 118, column: 5)
!350 = distinct !DILexicalBlock(scope: !340, file: !55, line: 118, column: 5)
!351 = !DILocation(line: 118, column: 5, scope: !350)
!352 = !DILocation(line: 119, column: 26, scope: !340)
!353 = !DILocation(line: 119, column: 31, scope: !340)
!354 = !DILocation(line: 119, column: 41, scope: !340)
!355 = !DILocation(line: 119, column: 49, scope: !340)
!356 = !DILocation(line: 119, column: 5, scope: !340)
!357 = !DILocation(line: 122, column: 1, scope: !340)
!358 = distinct !DISubprogram(name: "reader_cs", scope: !19, file: !19, line: 32, type: !116, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!359 = !DILocalVariable(name: "tid", arg: 1, scope: !358, file: !19, line: 32, type: !6)
!360 = !DILocation(line: 32, column: 21, scope: !358)
!361 = !DILocalVariable(name: "a", scope: !358, file: !19, line: 34, type: !6)
!362 = !DILocation(line: 34, column: 15, scope: !358)
!363 = !DILocalVariable(name: "b", scope: !358, file: !19, line: 35, type: !6)
!364 = !DILocation(line: 35, column: 15, scope: !358)
!365 = !DILocalVariable(name: "s", scope: !358, file: !19, line: 36, type: !312)
!366 = !DILocation(line: 36, column: 16, scope: !358)
!367 = !DILocation(line: 38, column: 5, scope: !358)
!368 = !DILocation(line: 39, column: 13, scope: !369)
!369 = distinct !DILexicalBlock(scope: !358, file: !19, line: 38, column: 14)
!370 = !DILocation(line: 39, column: 11, scope: !369)
!371 = !DILocation(line: 40, column: 13, scope: !369)
!372 = !DILocation(line: 40, column: 11, scope: !369)
!373 = !DILocation(line: 41, column: 13, scope: !369)
!374 = !DILocation(line: 41, column: 11, scope: !369)
!375 = !DILocation(line: 42, column: 5, scope: !369)
!376 = !DILocation(line: 43, column: 5, scope: !358)
!377 = distinct !{!377, !367, !376, !194}
!378 = !DILocation(line: 45, column: 5, scope: !379)
!379 = distinct !DILexicalBlock(scope: !380, file: !19, line: 45, column: 5)
!380 = distinct !DILexicalBlock(scope: !358, file: !19, line: 45, column: 5)
!381 = !DILocation(line: 45, column: 5, scope: !380)
!382 = !DILocation(line: 46, column: 5, scope: !383)
!383 = distinct !DILexicalBlock(scope: !384, file: !19, line: 46, column: 5)
!384 = distinct !DILexicalBlock(scope: !358, file: !19, line: 46, column: 5)
!385 = !DILocation(line: 46, column: 5, scope: !384)
!386 = !DILocation(line: 47, column: 5, scope: !358)
!387 = !DILocation(line: 47, column: 5, scope: !388)
!388 = distinct !DILexicalBlock(scope: !358, file: !19, line: 47, column: 5)
!389 = !DILocation(line: 47, column: 5, scope: !390)
!390 = distinct !DILexicalBlock(scope: !388, file: !19, line: 47, column: 5)
!391 = !DILocation(line: 47, column: 5, scope: !392)
!392 = distinct !DILexicalBlock(scope: !390, file: !19, line: 47, column: 5)
!393 = !DILocation(line: 47, column: 5, scope: !394)
!394 = distinct !DILexicalBlock(scope: !392, file: !19, line: 47, column: 5)
!395 = !DILocation(line: 47, column: 5, scope: !396)
!396 = distinct !DILexicalBlock(scope: !394, file: !19, line: 47, column: 5)
!397 = !DILocation(line: 48, column: 1, scope: !358)
!398 = distinct !DISubprogram(name: "seqlock_rbegin", scope: !55, file: !55, line: 137, type: !399, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!399 = !DISubroutineType(types: !400)
!400 = !{!312, !308}
!401 = !DILocalVariable(name: "seq", arg: 1, scope: !398, file: !55, line: 137, type: !308)
!402 = !DILocation(line: 137, column: 27, scope: !398)
!403 = !DILocation(line: 139, column: 32, scope: !398)
!404 = !DILocation(line: 139, column: 12, scope: !398)
!405 = !DILocation(line: 139, column: 5, scope: !398)
!406 = distinct !DISubprogram(name: "seqlock_rend", scope: !55, file: !55, line: 154, type: !407, scopeLine: 155, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!407 = !DISubroutineType(types: !408)
!408 = !{!409, !308, !312}
!409 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !410)
!410 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!411 = !DILocalVariable(name: "seq", arg: 1, scope: !406, file: !55, line: 154, type: !308)
!412 = !DILocation(line: 154, column: 25, scope: !406)
!413 = !DILocalVariable(name: "sv", arg: 2, scope: !406, file: !55, line: 154, type: !312)
!414 = !DILocation(line: 154, column: 41, scope: !406)
!415 = !DILocation(line: 156, column: 5, scope: !416)
!416 = distinct !DILexicalBlock(scope: !417, file: !55, line: 156, column: 5)
!417 = distinct !DILexicalBlock(scope: !406, file: !55, line: 156, column: 5)
!418 = !DILocation(line: 156, column: 5, scope: !417)
!419 = !DILocation(line: 157, column: 5, scope: !406)
!420 = !DILocation(line: 160, column: 32, scope: !406)
!421 = !DILocation(line: 160, column: 37, scope: !406)
!422 = !DILocation(line: 160, column: 12, scope: !406)
!423 = !DILocation(line: 160, column: 50, scope: !406)
!424 = !DILocation(line: 160, column: 47, scope: !406)
!425 = !DILocation(line: 160, column: 5, scope: !406)
!426 = distinct !DISubprogram(name: "_seqlock_await_even", scope: !55, file: !55, line: 48, type: !399, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!427 = !DILocalVariable(name: "seq", arg: 1, scope: !426, file: !55, line: 48, type: !308)
!428 = !DILocation(line: 48, column: 32, scope: !426)
!429 = !DILocalVariable(name: "count", scope: !426, file: !55, line: 50, type: !312)
!430 = !DILocation(line: 50, column: 16, scope: !426)
!431 = !DILocation(line: 50, column: 44, scope: !426)
!432 = !DILocation(line: 50, column: 49, scope: !426)
!433 = !DILocation(line: 50, column: 24, scope: !426)
!434 = !DILocation(line: 51, column: 5, scope: !426)
!435 = !DILocation(line: 51, column: 12, scope: !426)
!436 = !DILocation(line: 52, column: 42, scope: !437)
!437 = distinct !DILexicalBlock(scope: !426, file: !55, line: 51, column: 28)
!438 = !DILocation(line: 52, column: 47, scope: !437)
!439 = !DILocation(line: 52, column: 57, scope: !437)
!440 = !DILocation(line: 52, column: 17, scope: !437)
!441 = !DILocation(line: 52, column: 15, scope: !437)
!442 = distinct !{!442, !434, !443, !194}
!443 = !DILocation(line: 53, column: 5, scope: !426)
!444 = !DILocation(line: 54, column: 5, scope: !445)
!445 = distinct !DILexicalBlock(scope: !446, file: !55, line: 54, column: 5)
!446 = distinct !DILexicalBlock(scope: !426, file: !55, line: 54, column: 5)
!447 = !DILocation(line: 54, column: 5, scope: !446)
!448 = !DILocation(line: 55, column: 12, scope: !426)
!449 = !DILocation(line: 55, column: 5, scope: !426)
!450 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !451, file: !451, line: 723, type: !452, scopeLine: 724, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!451 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm32_v7.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8ee951cf1b7ef2fdbe0e98d85192720a")
!452 = !DISubroutineType(types: !453)
!453 = !{!6, !454, !6, !6}
!454 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 32)
!455 = !DILocalVariable(name: "a", arg: 1, scope: !450, file: !451, line: 723, type: !454)
!456 = !DILocation(line: 723, column: 36, scope: !450)
!457 = !DILocalVariable(name: "e", arg: 2, scope: !450, file: !451, line: 723, type: !6)
!458 = !DILocation(line: 723, column: 49, scope: !450)
!459 = !DILocalVariable(name: "v", arg: 3, scope: !450, file: !451, line: 723, type: !6)
!460 = !DILocation(line: 723, column: 62, scope: !450)
!461 = !DILocalVariable(name: "old", scope: !450, file: !451, line: 725, type: !6)
!462 = !DILocation(line: 725, column: 15, scope: !450)
!463 = !DILocalVariable(name: "tmp", scope: !450, file: !451, line: 726, type: !6)
!464 = !DILocation(line: 726, column: 15, scope: !450)
!465 = !DILocation(line: 739, column: 22, scope: !450)
!466 = !DILocation(line: 739, column: 37, scope: !450)
!467 = !DILocation(line: 739, column: 49, scope: !450)
!468 = !DILocation(line: 739, column: 52, scope: !450)
!469 = !DILocation(line: 727, column: 5, scope: !450)
!470 = !{i64 413029, i64 413044, i64 413059, i64 413091, i64 413124, i64 413143, i64 413183, i64 413211, i64 413230, i64 413245}
!471 = !DILocation(line: 741, column: 12, scope: !450)
!472 = !DILocation(line: 741, column: 5, scope: !450)
!473 = distinct !DISubprogram(name: "vatomic_fence_rel", scope: !451, file: !451, line: 42, type: !108, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!474 = !DILocation(line: 44, column: 5, scope: !473)
!475 = !{i64 393683}
!476 = !DILocation(line: 45, column: 1, scope: !473)
!477 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !451, file: !451, line: 93, type: !478, scopeLine: 94, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!478 = !DISubroutineType(types: !479)
!479 = !{!6, !480}
!480 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !481, size: 32)
!481 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !93)
!482 = !DILocalVariable(name: "a", arg: 1, scope: !477, file: !451, line: 93, type: !480)
!483 = !DILocation(line: 93, column: 39, scope: !477)
!484 = !DILocalVariable(name: "val", scope: !477, file: !451, line: 95, type: !6)
!485 = !DILocation(line: 95, column: 15, scope: !477)
!486 = !DILocation(line: 100, column: 19, scope: !477)
!487 = !DILocation(line: 100, column: 22, scope: !477)
!488 = !DILocation(line: 96, column: 5, scope: !477)
!489 = !{i64 395241, i64 395270}
!490 = !DILocation(line: 102, column: 12, scope: !477)
!491 = !DILocation(line: 102, column: 5, scope: !477)
!492 = distinct !DISubprogram(name: "vatomic32_await_neq_acq", scope: !493, file: !493, line: 4253, type: !494, scopeLine: 4254, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!493 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!494 = !DISubroutineType(types: !495)
!495 = !{!6, !480, !6}
!496 = !DILocalVariable(name: "a", arg: 1, scope: !492, file: !493, line: 4253, type: !480)
!497 = !DILocation(line: 4253, column: 44, scope: !492)
!498 = !DILocalVariable(name: "c", arg: 2, scope: !492, file: !493, line: 4253, type: !6)
!499 = !DILocation(line: 4253, column: 57, scope: !492)
!500 = !DILocalVariable(name: "cur", scope: !492, file: !493, line: 4255, type: !6)
!501 = !DILocation(line: 4255, column: 15, scope: !492)
!502 = !DILocation(line: 4256, column: 5, scope: !492)
!503 = !DILocation(line: 4257, column: 9, scope: !504)
!504 = distinct !DILexicalBlock(scope: !492, file: !493, line: 4256, column: 59)
!505 = !{i64 2148172863}
!506 = distinct !{!506, !502, !507, !194}
!507 = !DILocation(line: 4258, column: 5, scope: !492)
!508 = !DILocation(line: 4259, column: 12, scope: !492)
!509 = !DILocation(line: 4259, column: 5, scope: !492)
!510 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !451, file: !451, line: 111, type: !478, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!511 = !DILocalVariable(name: "a", arg: 1, scope: !510, file: !451, line: 111, type: !480)
!512 = !DILocation(line: 111, column: 39, scope: !510)
!513 = !DILocalVariable(name: "val", scope: !510, file: !451, line: 113, type: !6)
!514 = !DILocation(line: 113, column: 15, scope: !510)
!515 = !DILocation(line: 118, column: 19, scope: !510)
!516 = !DILocation(line: 118, column: 22, scope: !510)
!517 = !DILocation(line: 114, column: 5, scope: !510)
!518 = !{i64 395734, i64 395763}
!519 = !DILocation(line: 120, column: 12, scope: !510)
!520 = !DILocation(line: 120, column: 5, scope: !510)
!521 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !451, file: !451, line: 254, type: !522, scopeLine: 255, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!522 = !DISubroutineType(types: !523)
!523 = !{null, !454, !6}
!524 = !DILocalVariable(name: "a", arg: 1, scope: !521, file: !451, line: 254, type: !454)
!525 = !DILocation(line: 254, column: 34, scope: !521)
!526 = !DILocalVariable(name: "v", arg: 2, scope: !521, file: !451, line: 254, type: !6)
!527 = !DILocation(line: 254, column: 47, scope: !521)
!528 = !DILocation(line: 261, column: 19, scope: !521)
!529 = !DILocation(line: 261, column: 31, scope: !521)
!530 = !DILocation(line: 261, column: 34, scope: !521)
!531 = !DILocation(line: 256, column: 5, scope: !521)
!532 = !{i64 399588, i64 399610, i64 399637}
!533 = !DILocation(line: 263, column: 1, scope: !521)
!534 = distinct !DISubprogram(name: "vatomic_fence_acq", scope: !451, file: !451, line: 53, type: !108, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!535 = !DILocation(line: 55, column: 5, scope: !534)
!536 = !{i64 394021}
!537 = !DILocation(line: 56, column: 1, scope: !534)
