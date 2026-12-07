; ModuleID = '/opt/libvsync/test/spinlock/rec_seqlock.c'
source_filename = "/opt/libvsync/test/spinlock/rec_seqlock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.rec_seqlock_s = type { %struct.seqlock_s, %struct.vatomic32_s, i32 }
%struct.seqlock_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@lock = dso_local global %struct.rec_seqlock_s zeroinitializer, align 4, !dbg !0
@g_cs_x = dso_local global i32 0, align 4, !dbg !50
@g_cs_y = dso_local global i32 0, align 4, !dbg !52
@.str = private unnamed_addr constant [7 x i8] c"a == b\00", align 1, !dbg !18
@.str.1 = private unnamed_addr constant [42 x i8] c"/opt/libvsync/test/spinlock/rec_seqlock.c\00", align 1, !dbg !25
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !30
@.str.2 = private unnamed_addr constant [13 x i8] c"(s % 2) == 0\00", align 1, !dbg !36
@.str.3 = private unnamed_addr constant [7 x i8] c"x == y\00", align 1, !dbg !41
@__PRETTY_FUNCTION__.fini = private unnamed_addr constant [16 x i8] c"void fini(void)\00", align 1, !dbg !43
@.str.4 = private unnamed_addr constant [7 x i8] c"x == 2\00", align 1, !dbg !48
@.str.5 = private unnamed_addr constant [23 x i8] c"this value is reserved\00", align 1, !dbg !54
@.str.6 = private unnamed_addr constant [48 x i8] c"id != (4294967295U) && \22this value is reserved\22\00", align 1, !dbg !60
@.str.7 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/include/vsync/spinlock/rec_seqlock.h\00", align 1, !dbg !65
@__PRETTY_FUNCTION__.rec_seqlock_acquire = private unnamed_addr constant [53 x i8] c"void rec_seqlock_acquire(rec_seqlock_t *, vuint32_t)\00", align 1, !dbg !70
@.str.8 = private unnamed_addr constant [21 x i8] c"(((count)&1U) == 0U)\00", align 1, !dbg !75
@.str.9 = private unnamed_addr constant [47 x i8] c"/opt/libvsync/include/vsync/spinlock/seqlock.h\00", align 1, !dbg !81
@__PRETTY_FUNCTION__._seqlock_await_even = private unnamed_addr constant [44 x i8] c"seqvalue_t _seqlock_await_even(seqlock_t *)\00", align 1, !dbg !86
@.str.10 = private unnamed_addr constant [27 x i8] c"(cur_val & 0x1UL) == 0x1UL\00", align 1, !dbg !91
@__PRETTY_FUNCTION__.seqlock_release = private unnamed_addr constant [34 x i8] c"void seqlock_release(seqlock_t *)\00", align 1, !dbg !96
@.str.11 = private unnamed_addr constant [18 x i8] c"(((sv)&1U) == 0U)\00", align 1, !dbg !101
@__PRETTY_FUNCTION__.seqlock_rend = private unnamed_addr constant [46 x i8] c"vbool_t seqlock_rend(seqlock_t *, seqvalue_t)\00", align 1, !dbg !106

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !134 {
  ret void, !dbg !138
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !139 {
  ret void, !dbg !140
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !141 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !145, !DIExpression(), !146)
  br label %3, !dbg !147

3:                                                ; preds = %1
  br label %4, !dbg !148

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !150
  br label %6, !dbg !150

6:                                                ; preds = %4
  br label %7, !dbg !152

7:                                                ; preds = %6
  br label %8, !dbg !150

8:                                                ; preds = %7
  br label %9, !dbg !148

9:                                                ; preds = %8
  ret void, !dbg !154
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !155 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !156, !DIExpression(), !157)
  br label %3, !dbg !158

3:                                                ; preds = %1
  br label %4, !dbg !159

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !161
  br label %6, !dbg !161

6:                                                ; preds = %4
  br label %7, !dbg !163

7:                                                ; preds = %6
  br label %8, !dbg !161

8:                                                ; preds = %7
  br label %9, !dbg !159

9:                                                ; preds = %8
  ret void, !dbg !165
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !166 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !167, !DIExpression(), !168)
  br label %3, !dbg !169

3:                                                ; preds = %1
  br label %4, !dbg !170

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !172
  br label %6, !dbg !172

6:                                                ; preds = %4
  br label %7, !dbg !174

7:                                                ; preds = %6
  br label %8, !dbg !172

8:                                                ; preds = %7
  br label %9, !dbg !170

9:                                                ; preds = %8
  ret void, !dbg !176
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !177 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !178, !DIExpression(), !179)
  br label %3, !dbg !180

3:                                                ; preds = %1
  br label %4, !dbg !181

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !183
  br label %6, !dbg !183

6:                                                ; preds = %4
  br label %7, !dbg !185

7:                                                ; preds = %6
  br label %8, !dbg !183

8:                                                ; preds = %7
  br label %9, !dbg !181

9:                                                ; preds = %8
  ret void, !dbg !187
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !188 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !192, !DIExpression(), !198)
  call void @init(), !dbg !199
  call void @verification_loop_bound(i32 noundef 3), !dbg !200
    #dbg_declare(ptr %3, !201, !DIExpression(), !203)
  store i64 0, ptr %3, align 8, !dbg !203
  br label %6, !dbg !204

6:                                                ; preds = %15, %0
  %7 = load i64, ptr %3, align 8, !dbg !205
  %8 = icmp ult i64 %7, 2, !dbg !207
  br i1 %8, label %9, label %18, !dbg !208

9:                                                ; preds = %6
  %10 = load i64, ptr %3, align 8, !dbg !209
  %11 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %10, !dbg !211
  %12 = load i64, ptr %3, align 8, !dbg !212
  %13 = inttoptr i64 %12 to ptr, !dbg !213
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #4, !dbg !214
  br label %15, !dbg !215

15:                                               ; preds = %9
  %16 = load i64, ptr %3, align 8, !dbg !216
  %17 = add i64 %16, 1, !dbg !216
  store i64 %17, ptr %3, align 8, !dbg !216
  br label %6, !dbg !217, !llvm.loop !218

18:                                               ; preds = %6
  call void @verification_loop_bound(i32 noundef 5), !dbg !221
    #dbg_declare(ptr %4, !222, !DIExpression(), !224)
  store i64 2, ptr %4, align 8, !dbg !224
  br label %19, !dbg !225

19:                                               ; preds = %28, %18
  %20 = load i64, ptr %4, align 8, !dbg !226
  %21 = icmp ult i64 %20, 4, !dbg !228
  br i1 %21, label %22, label %31, !dbg !229

22:                                               ; preds = %19
  %23 = load i64, ptr %4, align 8, !dbg !230
  %24 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %23, !dbg !232
  %25 = load i64, ptr %4, align 8, !dbg !233
  %26 = inttoptr i64 %25 to ptr, !dbg !234
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #4, !dbg !235
  br label %28, !dbg !236

28:                                               ; preds = %22
  %29 = load i64, ptr %4, align 8, !dbg !237
  %30 = add i64 %29, 1, !dbg !237
  store i64 %30, ptr %4, align 8, !dbg !237
  br label %19, !dbg !238, !llvm.loop !239

31:                                               ; preds = %19
  call void @post(), !dbg !241
  call void @verification_loop_bound(i32 noundef 5), !dbg !242
    #dbg_declare(ptr %5, !243, !DIExpression(), !245)
  store i64 0, ptr %5, align 8, !dbg !245
  br label %32, !dbg !246

32:                                               ; preds = %40, %31
  %33 = load i64, ptr %5, align 8, !dbg !247
  %34 = icmp ult i64 %33, 4, !dbg !249
  br i1 %34, label %35, label %43, !dbg !250

35:                                               ; preds = %32
  %36 = load i64, ptr %5, align 8, !dbg !251
  %37 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %36, !dbg !253
  %38 = load i64, ptr %37, align 8, !dbg !253
  %39 = call i32 @pthread_join(i64 noundef %38, ptr noundef null), !dbg !254
  br label %40, !dbg !255

40:                                               ; preds = %35
  %41 = load i64, ptr %5, align 8, !dbg !256
  %42 = add i64 %41, 1, !dbg !256
  store i64 %42, ptr %5, align 8, !dbg !256
  br label %32, !dbg !257, !llvm.loop !258

43:                                               ; preds = %32
  call void @check(), !dbg !260
  call void @fini(), !dbg !261
  ret i32 0, !dbg !262
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !263 {
  call void @rec_seqlock_init(ptr noundef @lock), !dbg !264
  ret void, !dbg !265
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !266 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !268, !DIExpression(), !269)
  %3 = load i32, ptr %2, align 4, !dbg !270
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !271
  ret void, !dbg !272
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @writer(ptr noundef %0) #0 !dbg !273 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !276, !DIExpression(), !277)
    #dbg_declare(ptr %3, !278, !DIExpression(), !279)
  %4 = load ptr, ptr %2, align 8, !dbg !280
  %5 = ptrtoint ptr %4 to i64, !dbg !281
  %6 = trunc i64 %5 to i32, !dbg !282
  store i32 %6, ptr %3, align 4, !dbg !279
  %7 = load i32, ptr %3, align 4, !dbg !283
  call void @writer_acquire(i32 noundef %7), !dbg !284
  %8 = load i32, ptr %3, align 4, !dbg !285
  call void @writer_cs(i32 noundef %8), !dbg !286
  %9 = load i32, ptr %3, align 4, !dbg !287
  call void @writer_release(i32 noundef %9), !dbg !288
  ret ptr null, !dbg !289
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @reader(ptr noundef %0) #0 !dbg !290 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !291, !DIExpression(), !292)
    #dbg_declare(ptr %3, !293, !DIExpression(), !294)
  %4 = load ptr, ptr %2, align 8, !dbg !295
  %5 = ptrtoint ptr %4 to i64, !dbg !296
  %6 = trunc i64 %5 to i32, !dbg !297
  store i32 %6, ptr %3, align 4, !dbg !294
  %7 = load i32, ptr %3, align 4, !dbg !298
  call void @reader_acquire(i32 noundef %7), !dbg !299
  %8 = load i32, ptr %3, align 4, !dbg !300
  call void @reader_cs(i32 noundef %8), !dbg !301
  %9 = load i32, ptr %3, align 4, !dbg !302
  call void @reader_release(i32 noundef %9), !dbg !303
  ret ptr null, !dbg !304
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !305 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
    #dbg_declare(ptr %1, !306, !DIExpression(), !307)
  %3 = load i32, ptr @g_cs_x, align 4, !dbg !308
  store i32 %3, ptr %1, align 4, !dbg !307
    #dbg_declare(ptr %2, !309, !DIExpression(), !310)
  %4 = load i32, ptr @g_cs_y, align 4, !dbg !311
  store i32 %4, ptr %2, align 4, !dbg !310
  %5 = load i32, ptr %1, align 4, !dbg !312
  %6 = load i32, ptr %2, align 4, !dbg !312
  %7 = icmp eq i32 %5, %6, !dbg !312
  br i1 %7, label %8, label %9, !dbg !315

8:                                                ; preds = %0
  br label %10, !dbg !315

9:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 80, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !312
  unreachable, !dbg !312

10:                                               ; preds = %8
  %11 = load i32, ptr %1, align 4, !dbg !316
  %12 = icmp eq i32 %11, 2, !dbg !316
  br i1 %12, label %13, label %14, !dbg !319

13:                                               ; preds = %10
  br label %15, !dbg !319

14:                                               ; preds = %10
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 81, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !316
  unreachable, !dbg !316

15:                                               ; preds = %13
  br label %16, !dbg !320

16:                                               ; preds = %15
  br label %17, !dbg !321

17:                                               ; preds = %16
  %18 = load i32, ptr %1, align 4, !dbg !323
  br label %19, !dbg !323

19:                                               ; preds = %17
  %20 = load i32, ptr %2, align 4, !dbg !325
  br label %21, !dbg !325

21:                                               ; preds = %19
  br label %22, !dbg !327

22:                                               ; preds = %21
  br label %23, !dbg !325

23:                                               ; preds = %22
  br label %24, !dbg !323

24:                                               ; preds = %23
  br label %25, !dbg !321

25:                                               ; preds = %24
  ret void, !dbg !329
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !330 {
  %2 = alloca i32, align 4
  %3 = alloca i64, align 8
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !331, !DIExpression(), !332)
    #dbg_declare(ptr %3, !333, !DIExpression(), !337)
  store i64 0, ptr %3, align 8, !dbg !337
  call void @verification_loop_bound(i32 noundef 3), !dbg !338
  store i64 0, ptr %3, align 8, !dbg !339
  br label %4, !dbg !341

4:                                                ; preds = %9, %1
  %5 = load i64, ptr %3, align 8, !dbg !342
  %6 = icmp ult i64 %5, 2, !dbg !344
  br i1 %6, label %7, label %12, !dbg !345

7:                                                ; preds = %4
  %8 = load i32, ptr %2, align 4, !dbg !346
  call void @rec_seqlock_acquire(ptr noundef @lock, i32 noundef %8), !dbg !348
  br label %9, !dbg !349

9:                                                ; preds = %7
  %10 = load i64, ptr %3, align 8, !dbg !350
  %11 = add i64 %10, 1, !dbg !350
  store i64 %11, ptr %3, align 8, !dbg !350
  br label %4, !dbg !351, !llvm.loop !352

12:                                               ; preds = %4
  %13 = load i32, ptr @g_cs_x, align 4, !dbg !354
  %14 = add i32 %13, 1, !dbg !354
  store i32 %14, ptr @g_cs_x, align 4, !dbg !354
  %15 = load i32, ptr @g_cs_y, align 4, !dbg !355
  %16 = add i32 %15, 1, !dbg !355
  store i32 %16, ptr @g_cs_y, align 4, !dbg !355
  call void @verification_loop_bound(i32 noundef 3), !dbg !356
  store i64 0, ptr %3, align 8, !dbg !357
  br label %17, !dbg !359

17:                                               ; preds = %21, %12
  %18 = load i64, ptr %3, align 8, !dbg !360
  %19 = icmp ult i64 %18, 2, !dbg !362
  br i1 %19, label %20, label %24, !dbg !363

20:                                               ; preds = %17
  call void @rec_seqlock_release(ptr noundef @lock), !dbg !364
  br label %21, !dbg !366

21:                                               ; preds = %20
  %22 = load i64, ptr %3, align 8, !dbg !367
  %23 = add i64 %22, 1, !dbg !367
  store i64 %23, ptr %3, align 8, !dbg !367
  br label %17, !dbg !368, !llvm.loop !369

24:                                               ; preds = %17
  ret void, !dbg !371
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rec_seqlock_acquire(ptr noundef %0, i32 noundef %1) #0 !dbg !372 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !376, !DIExpression(), !377)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !378, !DIExpression(), !377)
  %5 = load i32, ptr %4, align 4, !dbg !379
  %6 = icmp ne i32 %5, -1, !dbg !379
  br i1 %6, label %7, label %9, !dbg !379

7:                                                ; preds = %2
  br i1 true, label %8, label %9, !dbg !382

8:                                                ; preds = %7
  br label %10, !dbg !382

9:                                                ; preds = %7, %2
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 33, ptr noundef @__PRETTY_FUNCTION__.rec_seqlock_acquire) #5, !dbg !379
  unreachable, !dbg !379

10:                                               ; preds = %8
  %11 = load ptr, ptr %3, align 8, !dbg !383
  %12 = getelementptr inbounds %struct.rec_seqlock_s, ptr %11, i32 0, i32 1, !dbg !383
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12), !dbg !383
  %14 = load i32, ptr %4, align 4, !dbg !383
  %15 = icmp eq i32 %13, %14, !dbg !383
  br i1 %15, label %16, label %21, !dbg !377

16:                                               ; preds = %10
  %17 = load ptr, ptr %3, align 8, !dbg !385
  %18 = getelementptr inbounds %struct.rec_seqlock_s, ptr %17, i32 0, i32 2, !dbg !385
  %19 = load i32, ptr %18, align 4, !dbg !385
  %20 = add i32 %19, 1, !dbg !385
  store i32 %20, ptr %18, align 4, !dbg !385
  br label %27, !dbg !385

21:                                               ; preds = %10
  %22 = load ptr, ptr %3, align 8, !dbg !377
  %23 = getelementptr inbounds %struct.rec_seqlock_s, ptr %22, i32 0, i32 0, !dbg !377
  call void @seqlock_acquire(ptr noundef %23), !dbg !377
  %24 = load ptr, ptr %3, align 8, !dbg !377
  %25 = getelementptr inbounds %struct.rec_seqlock_s, ptr %24, i32 0, i32 1, !dbg !377
  %26 = load i32, ptr %4, align 4, !dbg !377
  call void @vatomic32_write_rlx(ptr noundef %25, i32 noundef %26), !dbg !377
  br label %27, !dbg !377

27:                                               ; preds = %21, %16
  ret void, !dbg !377
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rec_seqlock_release(ptr noundef %0) #0 !dbg !387 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !390, !DIExpression(), !391)
  %3 = load ptr, ptr %2, align 8, !dbg !392
  %4 = getelementptr inbounds %struct.rec_seqlock_s, ptr %3, i32 0, i32 2, !dbg !392
  %5 = load i32, ptr %4, align 4, !dbg !392
  %6 = icmp eq i32 %5, 0, !dbg !392
  br i1 %6, label %7, label %12, !dbg !391

7:                                                ; preds = %1
  %8 = load ptr, ptr %2, align 8, !dbg !394
  %9 = getelementptr inbounds %struct.rec_seqlock_s, ptr %8, i32 0, i32 1, !dbg !394
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef -1), !dbg !394
  %10 = load ptr, ptr %2, align 8, !dbg !394
  %11 = getelementptr inbounds %struct.rec_seqlock_s, ptr %10, i32 0, i32 0, !dbg !394
  call void @seqlock_release(ptr noundef %11), !dbg !394
  br label %17, !dbg !394

12:                                               ; preds = %1
  %13 = load ptr, ptr %2, align 8, !dbg !396
  %14 = getelementptr inbounds %struct.rec_seqlock_s, ptr %13, i32 0, i32 2, !dbg !396
  %15 = load i32, ptr %14, align 4, !dbg !396
  %16 = add i32 %15, -1, !dbg !396
  store i32 %16, ptr %14, align 4, !dbg !396
  br label %17

17:                                               ; preds = %12, %7
  ret void, !dbg !391
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !398 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !399, !DIExpression(), !400)
    #dbg_declare(ptr %3, !401, !DIExpression(), !402)
  store i32 0, ptr %3, align 4, !dbg !402
    #dbg_declare(ptr %4, !403, !DIExpression(), !404)
  store i32 0, ptr %4, align 4, !dbg !404
    #dbg_declare(ptr %5, !405, !DIExpression(), !407)
  store i32 0, ptr %5, align 4, !dbg !407
  br label %7, !dbg !408

7:                                                ; preds = %1
    #dbg_declare(ptr %6, !409, !DIExpression(), !413)
  call void @verification_loop_begin(), !dbg !413
  br label %8, !dbg !413

8:                                                ; preds = %12, %7
  call void @verification_spin_start(), !dbg !414
  %9 = call i32 @rec_seqlock_rbegin(ptr noundef @lock), !dbg !417
  store i32 %9, ptr %5, align 4, !dbg !419
  %10 = load i32, ptr @g_cs_x, align 4, !dbg !420
  store i32 %10, ptr %3, align 4, !dbg !421
  %11 = load i32, ptr @g_cs_y, align 4, !dbg !422
  store i32 %11, ptr %4, align 4, !dbg !423
  br label %12, !dbg !424

12:                                               ; preds = %8
  %13 = load i32, ptr %5, align 4, !dbg !425
  %14 = call i1 @rec_seqlock_rend(ptr noundef @lock, i32 noundef %13), !dbg !425
  %15 = xor i1 %14, true, !dbg !425
  %16 = zext i1 %15 to i8, !dbg !425
  store i8 %16, ptr %6, align 1, !dbg !425
  %17 = load i8, ptr %6, align 1, !dbg !425
  %18 = trunc i8 %17 to i1, !dbg !425
  %19 = xor i1 %18, true, !dbg !425
  %20 = zext i1 %19 to i32, !dbg !425
  call void @verification_spin_end(i32 noundef %20), !dbg !425
  %21 = load i8, ptr %6, align 1, !dbg !425
  %22 = trunc i8 %21 to i1, !dbg !425
  br i1 %22, label %8, label %23, !dbg !424, !llvm.loop !426

23:                                               ; preds = %12
  br label %24, !dbg !425

24:                                               ; preds = %23
  %25 = load i32, ptr %3, align 4, !dbg !427
  %26 = load i32, ptr %4, align 4, !dbg !427
  %27 = icmp eq i32 %25, %26, !dbg !427
  br i1 %27, label %28, label %29, !dbg !430

28:                                               ; preds = %24
  br label %30, !dbg !430

29:                                               ; preds = %24
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 64, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !427
  unreachable, !dbg !427

30:                                               ; preds = %28
  %31 = load i32, ptr %5, align 4, !dbg !431
  %32 = urem i32 %31, 2, !dbg !431
  %33 = icmp eq i32 %32, 0, !dbg !431
  br i1 %33, label %34, label %35, !dbg !434

34:                                               ; preds = %30
  br label %36, !dbg !434

35:                                               ; preds = %30
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 65, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !431
  unreachable, !dbg !431

36:                                               ; preds = %34
  br label %37, !dbg !435

37:                                               ; preds = %36
  br label %38, !dbg !436

38:                                               ; preds = %37
  %39 = load i32, ptr %2, align 4, !dbg !438
  br label %40, !dbg !438

40:                                               ; preds = %38
  %41 = load i32, ptr %3, align 4, !dbg !440
  br label %42, !dbg !440

42:                                               ; preds = %40
  %43 = load i32, ptr %4, align 4, !dbg !442
  br label %44, !dbg !442

44:                                               ; preds = %42
  br label %45, !dbg !444

45:                                               ; preds = %44
  br label %46, !dbg !442

46:                                               ; preds = %45
  br label %47, !dbg !440

47:                                               ; preds = %46
  br label %48, !dbg !438

48:                                               ; preds = %47
  br label %49, !dbg !436

49:                                               ; preds = %48
  ret void, !dbg !446
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_begin() #0 !dbg !447 {
  ret void, !dbg !448
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_start() #0 !dbg !449 {
  ret void, !dbg !450
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @rec_seqlock_rbegin(ptr noundef %0) #0 !dbg !451 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !454, !DIExpression(), !455)
  %3 = load ptr, ptr %2, align 8, !dbg !456
  %4 = getelementptr inbounds %struct.rec_seqlock_s, ptr %3, i32 0, i32 0, !dbg !457
  %5 = call i32 @seqlock_rbegin(ptr noundef %4), !dbg !458
  ret i32 %5, !dbg !459
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @rec_seqlock_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !460 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !463, !DIExpression(), !464)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !465, !DIExpression(), !466)
  %5 = load ptr, ptr %3, align 8, !dbg !467
  %6 = getelementptr inbounds %struct.rec_seqlock_s, ptr %5, i32 0, i32 0, !dbg !468
  %7 = load i32, ptr %4, align 4, !dbg !469
  %8 = call i1 @seqlock_rend(ptr noundef %6, i32 noundef %7), !dbg !470
  ret i1 %8, !dbg !471
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !472 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !475, !DIExpression(), !476)
  ret void, !dbg !477
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rec_seqlock_init(ptr noundef %0) #0 !dbg !478 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !479, !DIExpression(), !480)
  %3 = load ptr, ptr %2, align 8, !dbg !480
  %4 = getelementptr inbounds %struct.rec_seqlock_s, ptr %3, i32 0, i32 0, !dbg !480
  call void @seqlock_init(ptr noundef %4), !dbg !480
  %5 = load ptr, ptr %2, align 8, !dbg !480
  %6 = getelementptr inbounds %struct.rec_seqlock_s, ptr %5, i32 0, i32 1, !dbg !480
  call void @vatomic32_init(ptr noundef %6, i32 noundef -1), !dbg !480
  %7 = load ptr, ptr %2, align 8, !dbg !480
  %8 = getelementptr inbounds %struct.rec_seqlock_s, ptr %7, i32 0, i32 2, !dbg !480
  store i32 0, ptr %8, align 4, !dbg !480
  ret void, !dbg !480
}

declare void @__VERIFIER_loop_bound(i32 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !481 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !486, !DIExpression(), !487)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !488, !srcloc !489
    #dbg_declare(ptr %3, !490, !DIExpression(), !491)
  %5 = load ptr, ptr %2, align 8, !dbg !492
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !493
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !494
  store i32 %7, ptr %4, align 4, !dbg !494
  %8 = load i32, ptr %4, align 4, !dbg !494
  store i32 %8, ptr %3, align 4, !dbg !491
  call void asm sideeffect "", "~{memory}"() #4, !dbg !495, !srcloc !496
  %9 = load i32, ptr %3, align 4, !dbg !497
  ret i32 %9, !dbg !498
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @seqlock_acquire(ptr noundef %0) #0 !dbg !499 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !503, !DIExpression(), !504)
    #dbg_declare(ptr %3, !505, !DIExpression(), !506)
  store i32 0, ptr %3, align 4, !dbg !506
    #dbg_declare(ptr %4, !507, !DIExpression(), !508)
  store i32 0, ptr %4, align 4, !dbg !508
  br label %5, !dbg !509

5:                                                ; preds = %19, %1
  %6 = load ptr, ptr %2, align 8, !dbg !510
  %7 = call i32 @_seqlock_await_even(ptr noundef %6), !dbg !512
  store i32 %7, ptr %3, align 4, !dbg !513
  %8 = load ptr, ptr %2, align 8, !dbg !514
  %9 = getelementptr inbounds %struct.seqlock_s, ptr %8, i32 0, i32 0, !dbg !515
  %10 = load i32, ptr %3, align 4, !dbg !516
  %11 = load i32, ptr %3, align 4, !dbg !517
  %12 = add i32 %11, 1, !dbg !518
  %13 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %9, i32 noundef %10, i32 noundef %12), !dbg !519
  store i32 %13, ptr %4, align 4, !dbg !520
  %14 = load i32, ptr %4, align 4, !dbg !521
  %15 = load i32, ptr %3, align 4, !dbg !523
  %16 = icmp eq i32 %14, %15, !dbg !524
  br i1 %16, label %17, label %18, !dbg !525

17:                                               ; preds = %5
  br label %20, !dbg !526

18:                                               ; preds = %5
  br label %19, !dbg !528

19:                                               ; preds = %18
  br i1 true, label %5, label %20, !dbg !528, !llvm.loop !529

20:                                               ; preds = %19, %17
  call void @vatomic_fence_rel(), !dbg !531
  ret void, !dbg !532
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !533 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !536, !DIExpression(), !537)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !538, !DIExpression(), !539)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !540, !srcloc !541
  %6 = load ptr, ptr %3, align 8, !dbg !542
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !543
  %8 = load i32, ptr %4, align 4, !dbg !544
  store i32 %8, ptr %5, align 4, !dbg !545
  %9 = load i32, ptr %5, align 4, !dbg !545
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !545
  call void asm sideeffect "", "~{memory}"() #4, !dbg !546, !srcloc !547
  ret void, !dbg !548
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @_seqlock_await_even(ptr noundef %0) #0 !dbg !549 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !552, !DIExpression(), !553)
    #dbg_declare(ptr %3, !554, !DIExpression(), !555)
  %4 = load ptr, ptr %2, align 8, !dbg !556
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !557
  %6 = call i32 @vatomic32_read_acq(ptr noundef %5), !dbg !558
  store i32 %6, ptr %3, align 4, !dbg !555
  br label %7, !dbg !559

7:                                                ; preds = %11, %1
  %8 = load i32, ptr %3, align 4, !dbg !560
  %9 = and i32 %8, 1, !dbg !560
  %10 = icmp eq i32 %9, 1, !dbg !560
  br i1 %10, label %11, label %16, !dbg !559

11:                                               ; preds = %7
  %12 = load ptr, ptr %2, align 8, !dbg !561
  %13 = getelementptr inbounds %struct.seqlock_s, ptr %12, i32 0, i32 0, !dbg !563
  %14 = load i32, ptr %3, align 4, !dbg !564
  %15 = call i32 @vatomic32_await_neq_acq(ptr noundef %13, i32 noundef %14), !dbg !565
  store i32 %15, ptr %3, align 4, !dbg !566
  br label %7, !dbg !559, !llvm.loop !567

16:                                               ; preds = %7
  %17 = load i32, ptr %3, align 4, !dbg !569
  %18 = and i32 %17, 1, !dbg !569
  %19 = icmp eq i32 %18, 0, !dbg !569
  br i1 %19, label %20, label %21, !dbg !572

20:                                               ; preds = %16
  br label %22, !dbg !572

21:                                               ; preds = %16
  call void @__assert_fail(ptr noundef @.str.8, ptr noundef @.str.9, i32 noundef 54, ptr noundef @__PRETTY_FUNCTION__._seqlock_await_even) #5, !dbg !569
  unreachable, !dbg !569

22:                                               ; preds = %20
  %23 = load i32, ptr %3, align 4, !dbg !573
  ret i32 %23, !dbg !574
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !575 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !578, !DIExpression(), !579)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !580, !DIExpression(), !581)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !582, !DIExpression(), !583)
    #dbg_declare(ptr %7, !584, !DIExpression(), !585)
  %10 = load i32, ptr %5, align 4, !dbg !586
  store i32 %10, ptr %7, align 4, !dbg !585
  call void asm sideeffect "", "~{memory}"() #4, !dbg !587, !srcloc !588
  %11 = load ptr, ptr %4, align 8, !dbg !589
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !590
  %13 = load i32, ptr %6, align 4, !dbg !591
  store i32 %13, ptr %8, align 4, !dbg !592
  %14 = load i32, ptr %7, align 4, !dbg !592
  %15 = load i32, ptr %8, align 4, !dbg !592
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !592
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !592
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !592
  br i1 %18, label %20, label %19, !dbg !592

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !592
  br label %20, !dbg !592

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !592
  store i8 %21, ptr %9, align 1, !dbg !592
  %22 = load i8, ptr %9, align 1, !dbg !592
  %23 = trunc i8 %22 to i1, !dbg !592
  call void asm sideeffect "", "~{memory}"() #4, !dbg !593, !srcloc !594
  %24 = load i32, ptr %7, align 4, !dbg !595
  ret i32 %24, !dbg !596
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic_fence_rel() #0 !dbg !597 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !598, !srcloc !599
  fence release, !dbg !600
  call void asm sideeffect "", "~{memory}"() #4, !dbg !601, !srcloc !602
  ret void, !dbg !603
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !604 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !605, !DIExpression(), !606)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !607, !srcloc !608
    #dbg_declare(ptr %3, !609, !DIExpression(), !610)
  %5 = load ptr, ptr %2, align 8, !dbg !611
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !612
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !613
  store i32 %7, ptr %4, align 4, !dbg !613
  %8 = load i32, ptr %4, align 4, !dbg !613
  store i32 %8, ptr %3, align 4, !dbg !610
  call void asm sideeffect "", "~{memory}"() #4, !dbg !614, !srcloc !615
  %9 = load i32, ptr %3, align 4, !dbg !616
  ret i32 %9, !dbg !617
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_neq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !618 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !622, !DIExpression(), !623)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !624, !DIExpression(), !625)
    #dbg_declare(ptr %5, !626, !DIExpression(), !627)
  store i32 0, ptr %5, align 4, !dbg !627
  call void @verification_loop_begin(), !dbg !628
  br label %6, !dbg !628

6:                                                ; preds = %20, %2
  call void @verification_spin_start(), !dbg !630
  %7 = load ptr, ptr %3, align 8, !dbg !630
  %8 = call i32 @vatomic32_read_acq(ptr noundef %7), !dbg !630
  store i32 %8, ptr %5, align 4, !dbg !630
  %9 = load i32, ptr %5, align 4, !dbg !630
  %10 = load i32, ptr %4, align 4, !dbg !630
  %11 = icmp eq i32 %9, %10, !dbg !630
  br i1 %11, label %12, label %13, !dbg !630

12:                                               ; preds = %6
  br label %14, !dbg !630

13:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !630
  br label %14, !dbg !630

14:                                               ; preds = %13, %12
  %15 = phi i32 [ 1, %12 ], [ 0, %13 ], !dbg !630
  %16 = icmp ne i32 %15, 0, !dbg !628
  br i1 %16, label %17, label %21, !dbg !628

17:                                               ; preds = %14
  br label %18, !dbg !632

18:                                               ; preds = %17
  br label %19, !dbg !634

19:                                               ; preds = %18
  br label %20, !dbg !636

20:                                               ; preds = %19
  call void @verification_spin_end(i32 noundef 0), !dbg !630
  br label %6, !dbg !630, !llvm.loop !637

21:                                               ; preds = %14
  %22 = load i32, ptr %5, align 4, !dbg !639
  ret i32 %22, !dbg !640
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @seqlock_release(ptr noundef %0) #0 !dbg !641 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !642, !DIExpression(), !643)
    #dbg_declare(ptr %3, !644, !DIExpression(), !645)
  %4 = load ptr, ptr %2, align 8, !dbg !646
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !647
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !648
  store i32 %6, ptr %3, align 4, !dbg !645
  %7 = load i32, ptr %3, align 4, !dbg !649
  %8 = zext i32 %7 to i64, !dbg !649
  %9 = and i64 %8, 1, !dbg !649
  %10 = icmp eq i64 %9, 1, !dbg !649
  br i1 %10, label %11, label %12, !dbg !652

11:                                               ; preds = %1
  br label %13, !dbg !652

12:                                               ; preds = %1
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.9, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.seqlock_release) #5, !dbg !649
  unreachable, !dbg !649

13:                                               ; preds = %11
  %14 = load ptr, ptr %2, align 8, !dbg !653
  %15 = getelementptr inbounds %struct.seqlock_s, ptr %14, i32 0, i32 0, !dbg !654
  %16 = load i32, ptr %3, align 4, !dbg !655
  %17 = add i32 %16, 1, !dbg !656
  call void @vatomic32_write_rel(ptr noundef %15, i32 noundef %17), !dbg !657
  ret void, !dbg !658
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !659 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !660, !DIExpression(), !661)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !662, !DIExpression(), !663)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !664, !srcloc !665
  %6 = load ptr, ptr %3, align 8, !dbg !666
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !667
  %8 = load i32, ptr %4, align 4, !dbg !668
  store i32 %8, ptr %5, align 4, !dbg !669
  %9 = load i32, ptr %5, align 4, !dbg !669
  store atomic i32 %9, ptr %7 release, align 4, !dbg !669
  call void asm sideeffect "", "~{memory}"() #4, !dbg !670, !srcloc !671
  ret void, !dbg !672
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @seqlock_rbegin(ptr noundef %0) #0 !dbg !673 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !674, !DIExpression(), !675)
  %3 = load ptr, ptr %2, align 8, !dbg !676
  %4 = call i32 @_seqlock_await_even(ptr noundef %3), !dbg !677
  ret i32 %4, !dbg !678
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @seqlock_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !679 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !682, !DIExpression(), !683)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !684, !DIExpression(), !685)
  %5 = load i32, ptr %4, align 4, !dbg !686
  %6 = and i32 %5, 1, !dbg !686
  %7 = icmp eq i32 %6, 0, !dbg !686
  br i1 %7, label %8, label %9, !dbg !689

8:                                                ; preds = %2
  br label %10, !dbg !689

9:                                                ; preds = %2
  call void @__assert_fail(ptr noundef @.str.11, ptr noundef @.str.9, i32 noundef 156, ptr noundef @__PRETTY_FUNCTION__.seqlock_rend) #5, !dbg !686
  unreachable, !dbg !686

10:                                               ; preds = %8
  call void @vatomic_fence_acq(), !dbg !690
  %11 = load ptr, ptr %3, align 8, !dbg !691
  %12 = getelementptr inbounds %struct.seqlock_s, ptr %11, i32 0, i32 0, !dbg !692
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12), !dbg !693
  %14 = load i32, ptr %4, align 4, !dbg !694
  %15 = icmp eq i32 %13, %14, !dbg !695
  ret i1 %15, !dbg !696
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic_fence_acq() #0 !dbg !697 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !698, !srcloc !699
  fence acquire, !dbg !700
  call void asm sideeffect "", "~{memory}"() #4, !dbg !701, !srcloc !702
  ret void, !dbg !703
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @seqlock_init(ptr noundef %0) #0 !dbg !704 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !705, !DIExpression(), !706)
  %3 = load ptr, ptr %2, align 8, !dbg !707
  %4 = getelementptr inbounds %struct.seqlock_s, ptr %3, i32 0, i32 0, !dbg !708
  call void @vatomic32_write_rlx(ptr noundef %4, i32 noundef 0), !dbg !709
  ret void, !dbg !710
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !711 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !712, !DIExpression(), !713)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !714, !DIExpression(), !715)
  %5 = load ptr, ptr %3, align 8, !dbg !716
  %6 = load i32, ptr %4, align 4, !dbg !717
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !718
  ret void, !dbg !719
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !720 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !721, !DIExpression(), !722)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !723, !DIExpression(), !724)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !725, !srcloc !726
  %6 = load ptr, ptr %3, align 8, !dbg !727
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !728
  %8 = load i32, ptr %4, align 4, !dbg !729
  store i32 %8, ptr %5, align 4, !dbg !730
  %9 = load i32, ptr %5, align 4, !dbg !730
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !730
  call void asm sideeffect "", "~{memory}"() #4, !dbg !731, !srcloc !732
  ret void, !dbg !733
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { nounwind }
attributes #5 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!126, !127, !128, !129, !130, !131, !132}
!llvm.ident = !{!133}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !20, line: 27, type: !111, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !17, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/rec_seqlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "6171f755bb0ee7e564dff22486154d0b")
!4 = !{!5, !6, !13}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 35, baseType: !8)
!7 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 26, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !11, line: 42, baseType: !12)
!11 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 37, baseType: !14)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !15, line: 79, baseType: !16)
!15 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!16 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!17 = !{!18, !25, !30, !36, !41, !43, !48, !0, !50, !52, !54, !60, !65, !70, !75, !81, !86, !91, !96, !101, !106}
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !20, line: 64, type: !21, isLocal: true, isDefinition: true)
!20 = !DIFile(filename: "libvsync/test/spinlock/rec_seqlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "6171f755bb0ee7e564dff22486154d0b")
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 56, elements: !23)
!22 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 7)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !20, line: 64, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 336, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 42)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !20, line: 64, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 208, elements: !34)
!33 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!34 = !{!35}
!35 = !DISubrange(count: 26)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !20, line: 65, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 104, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 13)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !20, line: 80, type: !21, isLocal: true, isDefinition: true)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(scope: null, file: !20, line: 80, type: !45, isLocal: true, isDefinition: true)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 128, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 16)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !20, line: 81, type: !21, isLocal: true, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !20, line: 29, type: !6, isLocal: false, isDefinition: true)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !20, line: 30, type: !6, isLocal: false, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(scope: null, file: !56, line: 32, type: !57, isLocal: true, isDefinition: true)
!56 = !DIFile(filename: "libvsync/include/vsync/spinlock/rec_seqlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "f2b7ad7d781fc028b3ea687be0e5adcf")
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 184, elements: !58)
!58 = !{!59}
!59 = !DISubrange(count: 23)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(scope: null, file: !56, line: 32, type: !62, isLocal: true, isDefinition: true)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 384, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 48)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression())
!66 = distinct !DIGlobalVariable(scope: null, file: !56, line: 32, type: !67, isLocal: true, isDefinition: true)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 408, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 51)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !56, line: 32, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 424, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 53)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !77, line: 54, type: !78, isLocal: true, isDefinition: true)
!77 = !DIFile(filename: "libvsync/include/vsync/spinlock/seqlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e17cc65a7830dd6905be4bcf167f24d7")
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 168, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 21)
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(scope: null, file: !77, line: 54, type: !83, isLocal: true, isDefinition: true)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 376, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 47)
!86 = !DIGlobalVariableExpression(var: !87, expr: !DIExpression())
!87 = distinct !DIGlobalVariable(scope: null, file: !77, line: 54, type: !88, isLocal: true, isDefinition: true)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 352, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 44)
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(scope: null, file: !77, line: 118, type: !93, isLocal: true, isDefinition: true)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 216, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 27)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(scope: null, file: !77, line: 118, type: !98, isLocal: true, isDefinition: true)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 272, elements: !99)
!99 = !{!100}
!100 = !DISubrange(count: 34)
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(scope: null, file: !77, line: 156, type: !103, isLocal: true, isDefinition: true)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 144, elements: !104)
!104 = !{!105}
!105 = !DISubrange(count: 18)
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(scope: null, file: !77, line: 156, type: !108, isLocal: true, isDefinition: true)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 368, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 46)
!111 = !DIDerivedType(tag: DW_TAG_typedef, name: "rec_seqlock_t", file: !56, line: 32, baseType: !112)
!112 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rec_seqlock_s", file: !56, line: 32, size: 96, elements: !113)
!113 = !{!114, !124, !125}
!114 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !112, file: !56, line: 32, baseType: !115, size: 32)
!115 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqlock_t", file: !77, line: 33, baseType: !116)
!116 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seqlock_s", file: !77, line: 30, size: 32, elements: !117)
!117 = !{!118}
!118 = !DIDerivedType(tag: DW_TAG_member, name: "seqcount", scope: !116, file: !77, line: 32, baseType: !119, size: 32, align: 32)
!119 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !120, line: 35, baseType: !121)
!120 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!121 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !120, line: 33, size: 32, align: 32, elements: !122)
!122 = !{!123}
!123 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !121, file: !120, line: 34, baseType: !6, size: 32)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !112, file: !56, line: 32, baseType: !119, size: 32, align: 32, offset: 32)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !112, file: !56, line: 32, baseType: !6, size: 32, offset: 64)
!126 = !{i32 7, !"Dwarf Version", i32 5}
!127 = !{i32 2, !"Debug Info Version", i32 3}
!128 = !{i32 1, !"wchar_size", i32 4}
!129 = !{i32 8, !"PIC Level", i32 2}
!130 = !{i32 7, !"PIE Level", i32 2}
!131 = !{i32 7, !"uwtable", i32 2}
!132 = !{i32 7, !"frame-pointer", i32 1}
!133 = !{!"Debian clang version 19.1.7 (3+b1)"}
!134 = distinct !DISubprogram(name: "post", scope: !135, file: !135, line: 60, type: !136, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!135 = !DIFile(filename: "libvsync/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d7d8f55e1b64cc4a2490f8e77d8a3c50")
!136 = !DISubroutineType(types: !137)
!137 = !{null}
!138 = !DILocation(line: 62, column: 1, scope: !134)
!139 = distinct !DISubprogram(name: "check", scope: !135, file: !135, line: 78, type: !136, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!140 = !DILocation(line: 80, column: 1, scope: !139)
!141 = distinct !DISubprogram(name: "writer_acquire", scope: !135, file: !135, line: 82, type: !142, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!142 = !DISubroutineType(types: !143)
!143 = !{null, !6}
!144 = !{}
!145 = !DILocalVariable(name: "tid", arg: 1, scope: !141, file: !135, line: 82, type: !6)
!146 = !DILocation(line: 82, column: 26, scope: !141)
!147 = !DILocation(line: 84, column: 5, scope: !141)
!148 = !DILocation(line: 84, column: 5, scope: !149)
!149 = distinct !DILexicalBlock(scope: !141, file: !135, line: 84, column: 5)
!150 = !DILocation(line: 84, column: 5, scope: !151)
!151 = distinct !DILexicalBlock(scope: !149, file: !135, line: 84, column: 5)
!152 = !DILocation(line: 84, column: 5, scope: !153)
!153 = distinct !DILexicalBlock(scope: !151, file: !135, line: 84, column: 5)
!154 = !DILocation(line: 85, column: 1, scope: !141)
!155 = distinct !DISubprogram(name: "writer_release", scope: !135, file: !135, line: 87, type: !142, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!156 = !DILocalVariable(name: "tid", arg: 1, scope: !155, file: !135, line: 87, type: !6)
!157 = !DILocation(line: 87, column: 26, scope: !155)
!158 = !DILocation(line: 89, column: 5, scope: !155)
!159 = !DILocation(line: 89, column: 5, scope: !160)
!160 = distinct !DILexicalBlock(scope: !155, file: !135, line: 89, column: 5)
!161 = !DILocation(line: 89, column: 5, scope: !162)
!162 = distinct !DILexicalBlock(scope: !160, file: !135, line: 89, column: 5)
!163 = !DILocation(line: 89, column: 5, scope: !164)
!164 = distinct !DILexicalBlock(scope: !162, file: !135, line: 89, column: 5)
!165 = !DILocation(line: 90, column: 1, scope: !155)
!166 = distinct !DISubprogram(name: "reader_acquire", scope: !135, file: !135, line: 92, type: !142, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!167 = !DILocalVariable(name: "tid", arg: 1, scope: !166, file: !135, line: 92, type: !6)
!168 = !DILocation(line: 92, column: 26, scope: !166)
!169 = !DILocation(line: 94, column: 5, scope: !166)
!170 = !DILocation(line: 94, column: 5, scope: !171)
!171 = distinct !DILexicalBlock(scope: !166, file: !135, line: 94, column: 5)
!172 = !DILocation(line: 94, column: 5, scope: !173)
!173 = distinct !DILexicalBlock(scope: !171, file: !135, line: 94, column: 5)
!174 = !DILocation(line: 94, column: 5, scope: !175)
!175 = distinct !DILexicalBlock(scope: !173, file: !135, line: 94, column: 5)
!176 = !DILocation(line: 95, column: 1, scope: !166)
!177 = distinct !DISubprogram(name: "reader_release", scope: !135, file: !135, line: 97, type: !142, scopeLine: 98, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!178 = !DILocalVariable(name: "tid", arg: 1, scope: !177, file: !135, line: 97, type: !6)
!179 = !DILocation(line: 97, column: 26, scope: !177)
!180 = !DILocation(line: 99, column: 5, scope: !177)
!181 = !DILocation(line: 99, column: 5, scope: !182)
!182 = distinct !DILexicalBlock(scope: !177, file: !135, line: 99, column: 5)
!183 = !DILocation(line: 99, column: 5, scope: !184)
!184 = distinct !DILexicalBlock(scope: !182, file: !135, line: 99, column: 5)
!185 = !DILocation(line: 99, column: 5, scope: !186)
!186 = distinct !DILexicalBlock(scope: !184, file: !135, line: 99, column: 5)
!187 = !DILocation(line: 100, column: 1, scope: !177)
!188 = distinct !DISubprogram(name: "main", scope: !135, file: !135, line: 155, type: !189, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!189 = !DISubroutineType(types: !190)
!190 = !{!191}
!191 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!192 = !DILocalVariable(name: "t", scope: !188, file: !135, line: 157, type: !193)
!193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !194, size: 256, elements: !196)
!194 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !195, line: 27, baseType: !16)
!195 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!196 = !{!197}
!197 = !DISubrange(count: 4)
!198 = !DILocation(line: 157, column: 15, scope: !188)
!199 = !DILocation(line: 164, column: 5, scope: !188)
!200 = !DILocation(line: 166, column: 5, scope: !188)
!201 = !DILocalVariable(name: "i", scope: !202, file: !135, line: 167, type: !13)
!202 = distinct !DILexicalBlock(scope: !188, file: !135, line: 167, column: 5)
!203 = !DILocation(line: 167, column: 21, scope: !202)
!204 = !DILocation(line: 167, column: 10, scope: !202)
!205 = !DILocation(line: 167, column: 28, scope: !206)
!206 = distinct !DILexicalBlock(scope: !202, file: !135, line: 167, column: 5)
!207 = !DILocation(line: 167, column: 30, scope: !206)
!208 = !DILocation(line: 167, column: 5, scope: !202)
!209 = !DILocation(line: 168, column: 33, scope: !210)
!210 = distinct !DILexicalBlock(scope: !206, file: !135, line: 167, column: 47)
!211 = !DILocation(line: 168, column: 31, scope: !210)
!212 = !DILocation(line: 168, column: 56, scope: !210)
!213 = !DILocation(line: 168, column: 48, scope: !210)
!214 = !DILocation(line: 168, column: 15, scope: !210)
!215 = !DILocation(line: 169, column: 5, scope: !210)
!216 = !DILocation(line: 167, column: 43, scope: !206)
!217 = !DILocation(line: 167, column: 5, scope: !206)
!218 = distinct !{!218, !208, !219, !220}
!219 = !DILocation(line: 169, column: 5, scope: !202)
!220 = !{!"llvm.loop.mustprogress"}
!221 = !DILocation(line: 171, column: 5, scope: !188)
!222 = !DILocalVariable(name: "i", scope: !223, file: !135, line: 172, type: !13)
!223 = distinct !DILexicalBlock(scope: !188, file: !135, line: 172, column: 5)
!224 = !DILocation(line: 172, column: 21, scope: !223)
!225 = !DILocation(line: 172, column: 10, scope: !223)
!226 = !DILocation(line: 172, column: 35, scope: !227)
!227 = distinct !DILexicalBlock(scope: !223, file: !135, line: 172, column: 5)
!228 = !DILocation(line: 172, column: 37, scope: !227)
!229 = !DILocation(line: 172, column: 5, scope: !223)
!230 = !DILocation(line: 173, column: 33, scope: !231)
!231 = distinct !DILexicalBlock(scope: !227, file: !135, line: 172, column: 54)
!232 = !DILocation(line: 173, column: 31, scope: !231)
!233 = !DILocation(line: 173, column: 56, scope: !231)
!234 = !DILocation(line: 173, column: 48, scope: !231)
!235 = !DILocation(line: 173, column: 15, scope: !231)
!236 = !DILocation(line: 174, column: 5, scope: !231)
!237 = !DILocation(line: 172, column: 50, scope: !227)
!238 = !DILocation(line: 172, column: 5, scope: !227)
!239 = distinct !{!239, !229, !240, !220}
!240 = !DILocation(line: 174, column: 5, scope: !223)
!241 = !DILocation(line: 176, column: 5, scope: !188)
!242 = !DILocation(line: 178, column: 5, scope: !188)
!243 = !DILocalVariable(name: "i", scope: !244, file: !135, line: 179, type: !13)
!244 = distinct !DILexicalBlock(scope: !188, file: !135, line: 179, column: 5)
!245 = !DILocation(line: 179, column: 21, scope: !244)
!246 = !DILocation(line: 179, column: 10, scope: !244)
!247 = !DILocation(line: 179, column: 28, scope: !248)
!248 = distinct !DILexicalBlock(scope: !244, file: !135, line: 179, column: 5)
!249 = !DILocation(line: 179, column: 30, scope: !248)
!250 = !DILocation(line: 179, column: 5, scope: !244)
!251 = !DILocation(line: 180, column: 30, scope: !252)
!252 = distinct !DILexicalBlock(scope: !248, file: !135, line: 179, column: 47)
!253 = !DILocation(line: 180, column: 28, scope: !252)
!254 = !DILocation(line: 180, column: 15, scope: !252)
!255 = !DILocation(line: 181, column: 5, scope: !252)
!256 = !DILocation(line: 179, column: 43, scope: !248)
!257 = !DILocation(line: 179, column: 5, scope: !248)
!258 = distinct !{!258, !250, !259, !220}
!259 = !DILocation(line: 181, column: 5, scope: !244)
!260 = !DILocation(line: 188, column: 5, scope: !188)
!261 = !DILocation(line: 189, column: 5, scope: !188)
!262 = !DILocation(line: 191, column: 5, scope: !188)
!263 = distinct !DISubprogram(name: "init", scope: !20, file: !20, line: 70, type: !136, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!264 = !DILocation(line: 72, column: 5, scope: !263)
!265 = !DILocation(line: 73, column: 1, scope: !263)
!266 = distinct !DISubprogram(name: "verification_loop_bound", scope: !267, file: !267, line: 79, type: !142, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!267 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!268 = !DILocalVariable(name: "bound", arg: 1, scope: !266, file: !267, line: 79, type: !6)
!269 = !DILocation(line: 79, column: 35, scope: !266)
!270 = !DILocation(line: 81, column: 27, scope: !266)
!271 = !DILocation(line: 81, column: 5, scope: !266)
!272 = !DILocation(line: 82, column: 1, scope: !266)
!273 = distinct !DISubprogram(name: "writer", scope: !135, file: !135, line: 134, type: !274, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!274 = !DISubroutineType(types: !275)
!275 = !{!5, !5}
!276 = !DILocalVariable(name: "arg", arg: 1, scope: !273, file: !135, line: 134, type: !5)
!277 = !DILocation(line: 134, column: 14, scope: !273)
!278 = !DILocalVariable(name: "tid", scope: !273, file: !135, line: 136, type: !6)
!279 = !DILocation(line: 136, column: 15, scope: !273)
!280 = !DILocation(line: 136, column: 44, scope: !273)
!281 = !DILocation(line: 136, column: 32, scope: !273)
!282 = !DILocation(line: 136, column: 21, scope: !273)
!283 = !DILocation(line: 137, column: 20, scope: !273)
!284 = !DILocation(line: 137, column: 5, scope: !273)
!285 = !DILocation(line: 138, column: 15, scope: !273)
!286 = !DILocation(line: 138, column: 5, scope: !273)
!287 = !DILocation(line: 139, column: 20, scope: !273)
!288 = !DILocation(line: 139, column: 5, scope: !273)
!289 = !DILocation(line: 140, column: 5, scope: !273)
!290 = distinct !DISubprogram(name: "reader", scope: !135, file: !135, line: 144, type: !274, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!291 = !DILocalVariable(name: "arg", arg: 1, scope: !290, file: !135, line: 144, type: !5)
!292 = !DILocation(line: 144, column: 14, scope: !290)
!293 = !DILocalVariable(name: "tid", scope: !290, file: !135, line: 146, type: !6)
!294 = !DILocation(line: 146, column: 15, scope: !290)
!295 = !DILocation(line: 146, column: 44, scope: !290)
!296 = !DILocation(line: 146, column: 32, scope: !290)
!297 = !DILocation(line: 146, column: 21, scope: !290)
!298 = !DILocation(line: 147, column: 20, scope: !290)
!299 = !DILocation(line: 147, column: 5, scope: !290)
!300 = !DILocation(line: 148, column: 15, scope: !290)
!301 = !DILocation(line: 148, column: 5, scope: !290)
!302 = !DILocation(line: 149, column: 20, scope: !290)
!303 = !DILocation(line: 149, column: 5, scope: !290)
!304 = !DILocation(line: 151, column: 5, scope: !290)
!305 = distinct !DISubprogram(name: "fini", scope: !20, file: !20, line: 76, type: !136, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!306 = !DILocalVariable(name: "x", scope: !305, file: !20, line: 78, type: !6)
!307 = !DILocation(line: 78, column: 15, scope: !305)
!308 = !DILocation(line: 78, column: 19, scope: !305)
!309 = !DILocalVariable(name: "y", scope: !305, file: !20, line: 79, type: !6)
!310 = !DILocation(line: 79, column: 15, scope: !305)
!311 = !DILocation(line: 79, column: 19, scope: !305)
!312 = !DILocation(line: 80, column: 5, scope: !313)
!313 = distinct !DILexicalBlock(scope: !314, file: !20, line: 80, column: 5)
!314 = distinct !DILexicalBlock(scope: !305, file: !20, line: 80, column: 5)
!315 = !DILocation(line: 80, column: 5, scope: !314)
!316 = !DILocation(line: 81, column: 5, scope: !317)
!317 = distinct !DILexicalBlock(scope: !318, file: !20, line: 81, column: 5)
!318 = distinct !DILexicalBlock(scope: !305, file: !20, line: 81, column: 5)
!319 = !DILocation(line: 81, column: 5, scope: !318)
!320 = !DILocation(line: 82, column: 5, scope: !305)
!321 = !DILocation(line: 82, column: 5, scope: !322)
!322 = distinct !DILexicalBlock(scope: !305, file: !20, line: 82, column: 5)
!323 = !DILocation(line: 82, column: 5, scope: !324)
!324 = distinct !DILexicalBlock(scope: !322, file: !20, line: 82, column: 5)
!325 = !DILocation(line: 82, column: 5, scope: !326)
!326 = distinct !DILexicalBlock(scope: !324, file: !20, line: 82, column: 5)
!327 = !DILocation(line: 82, column: 5, scope: !328)
!328 = distinct !DILexicalBlock(scope: !326, file: !20, line: 82, column: 5)
!329 = !DILocation(line: 83, column: 1, scope: !305)
!330 = distinct !DISubprogram(name: "writer_cs", scope: !20, file: !20, line: 33, type: !142, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!331 = !DILocalVariable(name: "tid", arg: 1, scope: !330, file: !20, line: 33, type: !6)
!332 = !DILocation(line: 33, column: 21, scope: !330)
!333 = !DILocalVariable(name: "i", scope: !330, file: !20, line: 35, type: !334)
!334 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !7, line: 43, baseType: !335)
!335 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !336, line: 18, baseType: !16)
!336 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!337 = !DILocation(line: 35, column: 13, scope: !330)
!338 = !DILocation(line: 37, column: 5, scope: !330)
!339 = !DILocation(line: 38, column: 12, scope: !340)
!340 = distinct !DILexicalBlock(scope: !330, file: !20, line: 38, column: 5)
!341 = !DILocation(line: 38, column: 10, scope: !340)
!342 = !DILocation(line: 38, column: 17, scope: !343)
!343 = distinct !DILexicalBlock(scope: !340, file: !20, line: 38, column: 5)
!344 = !DILocation(line: 38, column: 19, scope: !343)
!345 = !DILocation(line: 38, column: 5, scope: !340)
!346 = !DILocation(line: 39, column: 36, scope: !347)
!347 = distinct !DILexicalBlock(scope: !343, file: !20, line: 38, column: 41)
!348 = !DILocation(line: 39, column: 9, scope: !347)
!349 = !DILocation(line: 40, column: 5, scope: !347)
!350 = !DILocation(line: 38, column: 37, scope: !343)
!351 = !DILocation(line: 38, column: 5, scope: !343)
!352 = distinct !{!352, !345, !353, !220}
!353 = !DILocation(line: 40, column: 5, scope: !340)
!354 = !DILocation(line: 41, column: 11, scope: !330)
!355 = !DILocation(line: 42, column: 11, scope: !330)
!356 = !DILocation(line: 44, column: 5, scope: !330)
!357 = !DILocation(line: 45, column: 12, scope: !358)
!358 = distinct !DILexicalBlock(scope: !330, file: !20, line: 45, column: 5)
!359 = !DILocation(line: 45, column: 10, scope: !358)
!360 = !DILocation(line: 45, column: 17, scope: !361)
!361 = distinct !DILexicalBlock(scope: !358, file: !20, line: 45, column: 5)
!362 = !DILocation(line: 45, column: 19, scope: !361)
!363 = !DILocation(line: 45, column: 5, scope: !358)
!364 = !DILocation(line: 46, column: 9, scope: !365)
!365 = distinct !DILexicalBlock(scope: !361, file: !20, line: 45, column: 41)
!366 = !DILocation(line: 47, column: 5, scope: !365)
!367 = !DILocation(line: 45, column: 37, scope: !361)
!368 = !DILocation(line: 45, column: 5, scope: !361)
!369 = distinct !{!369, !363, !370, !220}
!370 = !DILocation(line: 47, column: 5, scope: !358)
!371 = !DILocation(line: 48, column: 1, scope: !330)
!372 = distinct !DISubprogram(name: "rec_seqlock_acquire", scope: !56, file: !56, line: 32, type: !373, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!373 = !DISubroutineType(types: !374)
!374 = !{null, !375, !6}
!375 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !111, size: 64)
!376 = !DILocalVariable(name: "l", arg: 1, scope: !372, file: !56, line: 32, type: !375)
!377 = !DILocation(line: 32, column: 1, scope: !372)
!378 = !DILocalVariable(name: "id", arg: 2, scope: !372, file: !56, line: 32, type: !6)
!379 = !DILocation(line: 32, column: 1, scope: !380)
!380 = distinct !DILexicalBlock(scope: !381, file: !56, line: 32, column: 1)
!381 = distinct !DILexicalBlock(scope: !372, file: !56, line: 32, column: 1)
!382 = !DILocation(line: 32, column: 1, scope: !381)
!383 = !DILocation(line: 32, column: 1, scope: !384)
!384 = distinct !DILexicalBlock(scope: !372, file: !56, line: 32, column: 1)
!385 = !DILocation(line: 32, column: 1, scope: !386)
!386 = distinct !DILexicalBlock(scope: !384, file: !56, line: 32, column: 1)
!387 = distinct !DISubprogram(name: "rec_seqlock_release", scope: !56, file: !56, line: 32, type: !388, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!388 = !DISubroutineType(types: !389)
!389 = !{null, !375}
!390 = !DILocalVariable(name: "l", arg: 1, scope: !387, file: !56, line: 32, type: !375)
!391 = !DILocation(line: 32, column: 1, scope: !387)
!392 = !DILocation(line: 32, column: 1, scope: !393)
!393 = distinct !DILexicalBlock(scope: !387, file: !56, line: 32, column: 1)
!394 = !DILocation(line: 32, column: 1, scope: !395)
!395 = distinct !DILexicalBlock(scope: !393, file: !56, line: 32, column: 1)
!396 = !DILocation(line: 32, column: 1, scope: !397)
!397 = distinct !DILexicalBlock(scope: !393, file: !56, line: 32, column: 1)
!398 = distinct !DISubprogram(name: "reader_cs", scope: !20, file: !20, line: 51, type: !142, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!399 = !DILocalVariable(name: "tid", arg: 1, scope: !398, file: !20, line: 51, type: !6)
!400 = !DILocation(line: 51, column: 21, scope: !398)
!401 = !DILocalVariable(name: "a", scope: !398, file: !20, line: 53, type: !6)
!402 = !DILocation(line: 53, column: 15, scope: !398)
!403 = !DILocalVariable(name: "b", scope: !398, file: !20, line: 54, type: !6)
!404 = !DILocation(line: 54, column: 15, scope: !398)
!405 = !DILocalVariable(name: "s", scope: !398, file: !20, line: 55, type: !406)
!406 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqvalue_t", file: !77, line: 28, baseType: !6)
!407 = !DILocation(line: 55, column: 16, scope: !398)
!408 = !DILocation(line: 57, column: 5, scope: !398)
!409 = !DILocalVariable(name: "__tmp", scope: !410, file: !20, line: 57, type: !411)
!410 = distinct !DILexicalBlock(scope: !398, file: !20, line: 57, column: 5)
!411 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 44, baseType: !412)
!412 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!413 = !DILocation(line: 57, column: 5, scope: !410)
!414 = !DILocation(line: 57, column: 5, scope: !415)
!415 = distinct !DILexicalBlock(scope: !416, file: !20, line: 57, column: 5)
!416 = distinct !DILexicalBlock(scope: !410, file: !20, line: 57, column: 5)
!417 = !DILocation(line: 58, column: 13, scope: !418)
!418 = distinct !DILexicalBlock(scope: !416, file: !20, line: 57, column: 14)
!419 = !DILocation(line: 58, column: 11, scope: !418)
!420 = !DILocation(line: 59, column: 13, scope: !418)
!421 = !DILocation(line: 59, column: 11, scope: !418)
!422 = !DILocation(line: 60, column: 13, scope: !418)
!423 = !DILocation(line: 60, column: 11, scope: !418)
!424 = !DILocation(line: 62, column: 5, scope: !416)
!425 = !DILocation(line: 62, column: 5, scope: !410)
!426 = distinct !{!426, !413, !425, !220}
!427 = !DILocation(line: 64, column: 5, scope: !428)
!428 = distinct !DILexicalBlock(scope: !429, file: !20, line: 64, column: 5)
!429 = distinct !DILexicalBlock(scope: !398, file: !20, line: 64, column: 5)
!430 = !DILocation(line: 64, column: 5, scope: !429)
!431 = !DILocation(line: 65, column: 5, scope: !432)
!432 = distinct !DILexicalBlock(scope: !433, file: !20, line: 65, column: 5)
!433 = distinct !DILexicalBlock(scope: !398, file: !20, line: 65, column: 5)
!434 = !DILocation(line: 65, column: 5, scope: !433)
!435 = !DILocation(line: 66, column: 5, scope: !398)
!436 = !DILocation(line: 66, column: 5, scope: !437)
!437 = distinct !DILexicalBlock(scope: !398, file: !20, line: 66, column: 5)
!438 = !DILocation(line: 66, column: 5, scope: !439)
!439 = distinct !DILexicalBlock(scope: !437, file: !20, line: 66, column: 5)
!440 = !DILocation(line: 66, column: 5, scope: !441)
!441 = distinct !DILexicalBlock(scope: !439, file: !20, line: 66, column: 5)
!442 = !DILocation(line: 66, column: 5, scope: !443)
!443 = distinct !DILexicalBlock(scope: !441, file: !20, line: 66, column: 5)
!444 = !DILocation(line: 66, column: 5, scope: !445)
!445 = distinct !DILexicalBlock(scope: !443, file: !20, line: 66, column: 5)
!446 = !DILocation(line: 67, column: 1, scope: !398)
!447 = distinct !DISubprogram(name: "verification_loop_begin", scope: !267, file: !267, line: 28, type: !136, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!448 = !DILocation(line: 31, column: 1, scope: !447)
!449 = distinct !DISubprogram(name: "verification_spin_start", scope: !267, file: !267, line: 33, type: !136, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!450 = !DILocation(line: 36, column: 1, scope: !449)
!451 = distinct !DISubprogram(name: "rec_seqlock_rbegin", scope: !56, file: !56, line: 78, type: !452, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!452 = !DISubroutineType(types: !453)
!453 = !{!406, !375}
!454 = !DILocalVariable(name: "l", arg: 1, scope: !451, file: !56, line: 78, type: !375)
!455 = !DILocation(line: 78, column: 35, scope: !451)
!456 = !DILocation(line: 80, column: 28, scope: !451)
!457 = !DILocation(line: 80, column: 31, scope: !451)
!458 = !DILocation(line: 80, column: 12, scope: !451)
!459 = !DILocation(line: 80, column: 5, scope: !451)
!460 = distinct !DISubprogram(name: "rec_seqlock_rend", scope: !56, file: !56, line: 98, type: !461, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!461 = !DISubroutineType(types: !462)
!462 = !{!411, !375, !406}
!463 = !DILocalVariable(name: "l", arg: 1, scope: !460, file: !56, line: 98, type: !375)
!464 = !DILocation(line: 98, column: 33, scope: !460)
!465 = !DILocalVariable(name: "sv", arg: 2, scope: !460, file: !56, line: 98, type: !406)
!466 = !DILocation(line: 98, column: 47, scope: !460)
!467 = !DILocation(line: 100, column: 26, scope: !460)
!468 = !DILocation(line: 100, column: 29, scope: !460)
!469 = !DILocation(line: 100, column: 35, scope: !460)
!470 = !DILocation(line: 100, column: 12, scope: !460)
!471 = !DILocation(line: 100, column: 5, scope: !460)
!472 = distinct !DISubprogram(name: "verification_spin_end", scope: !267, file: !267, line: 38, type: !473, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!473 = !DISubroutineType(types: !474)
!474 = !{null, !191}
!475 = !DILocalVariable(name: "v", arg: 1, scope: !472, file: !267, line: 38, type: !191)
!476 = !DILocation(line: 38, column: 27, scope: !472)
!477 = !DILocation(line: 41, column: 1, scope: !472)
!478 = distinct !DISubprogram(name: "rec_seqlock_init", scope: !56, file: !56, line: 32, type: !388, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!479 = !DILocalVariable(name: "l", arg: 1, scope: !478, file: !56, line: 32, type: !375)
!480 = !DILocation(line: 32, column: 1, scope: !478)
!481 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !482, file: !482, line: 201, type: !483, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!482 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!483 = !DISubroutineType(types: !484)
!484 = !{!6, !485}
!485 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !119, size: 64)
!486 = !DILocalVariable(name: "a", arg: 1, scope: !481, file: !482, line: 201, type: !485)
!487 = !DILocation(line: 201, column: 33, scope: !481)
!488 = !DILocation(line: 203, column: 5, scope: !481)
!489 = !{i64 2147942543}
!490 = !DILocalVariable(name: "tmp", scope: !481, file: !482, line: 204, type: !6)
!491 = !DILocation(line: 204, column: 15, scope: !481)
!492 = !DILocation(line: 205, column: 10, scope: !481)
!493 = !DILocation(line: 205, column: 13, scope: !481)
!494 = !DILocation(line: 204, column: 32, scope: !481)
!495 = !DILocation(line: 206, column: 5, scope: !481)
!496 = !{i64 2147942589}
!497 = !DILocation(line: 207, column: 12, scope: !481)
!498 = !DILocation(line: 207, column: 5, scope: !481)
!499 = distinct !DISubprogram(name: "seqlock_acquire", scope: !77, file: !77, line: 81, type: !500, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!500 = !DISubroutineType(types: !501)
!501 = !{null, !502}
!502 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !115, size: 64)
!503 = !DILocalVariable(name: "seq", arg: 1, scope: !499, file: !77, line: 81, type: !502)
!504 = !DILocation(line: 81, column: 28, scope: !499)
!505 = !DILocalVariable(name: "count", scope: !499, file: !77, line: 83, type: !406)
!506 = !DILocation(line: 83, column: 16, scope: !499)
!507 = !DILocalVariable(name: "o_count", scope: !499, file: !77, line: 84, type: !406)
!508 = !DILocation(line: 84, column: 16, scope: !499)
!509 = !DILocation(line: 86, column: 5, scope: !499)
!510 = !DILocation(line: 88, column: 37, scope: !511)
!511 = distinct !DILexicalBlock(scope: !499, file: !77, line: 86, column: 8)
!512 = !DILocation(line: 88, column: 17, scope: !511)
!513 = !DILocation(line: 88, column: 15, scope: !511)
!514 = !DILocation(line: 91, column: 42, scope: !511)
!515 = !DILocation(line: 91, column: 47, scope: !511)
!516 = !DILocation(line: 91, column: 57, scope: !511)
!517 = !DILocation(line: 91, column: 64, scope: !511)
!518 = !DILocation(line: 91, column: 70, scope: !511)
!519 = !DILocation(line: 91, column: 19, scope: !511)
!520 = !DILocation(line: 91, column: 17, scope: !511)
!521 = !DILocation(line: 94, column: 13, scope: !522)
!522 = distinct !DILexicalBlock(scope: !511, file: !77, line: 94, column: 13)
!523 = !DILocation(line: 94, column: 24, scope: !522)
!524 = !DILocation(line: 94, column: 21, scope: !522)
!525 = !DILocation(line: 94, column: 13, scope: !511)
!526 = !DILocation(line: 95, column: 13, scope: !527)
!527 = distinct !DILexicalBlock(scope: !522, file: !77, line: 94, column: 31)
!528 = !DILocation(line: 97, column: 5, scope: !511)
!529 = distinct !{!529, !509, !530}
!530 = !DILocation(line: 97, column: 18, scope: !499)
!531 = !DILocation(line: 99, column: 5, scope: !499)
!532 = !DILocation(line: 100, column: 1, scope: !499)
!533 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !482, file: !482, line: 459, type: !534, scopeLine: 460, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!534 = !DISubroutineType(types: !535)
!535 = !{null, !485, !6}
!536 = !DILocalVariable(name: "a", arg: 1, scope: !533, file: !482, line: 459, type: !485)
!537 = !DILocation(line: 459, column: 34, scope: !533)
!538 = !DILocalVariable(name: "v", arg: 2, scope: !533, file: !482, line: 459, type: !6)
!539 = !DILocation(line: 459, column: 47, scope: !533)
!540 = !DILocation(line: 461, column: 5, scope: !533)
!541 = !{i64 2147944055}
!542 = !DILocation(line: 462, column: 23, scope: !533)
!543 = !DILocation(line: 462, column: 26, scope: !533)
!544 = !DILocation(line: 462, column: 30, scope: !533)
!545 = !DILocation(line: 462, column: 5, scope: !533)
!546 = !DILocation(line: 463, column: 5, scope: !533)
!547 = !{i64 2147944101}
!548 = !DILocation(line: 464, column: 1, scope: !533)
!549 = distinct !DISubprogram(name: "_seqlock_await_even", scope: !77, file: !77, line: 48, type: !550, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!550 = !DISubroutineType(types: !551)
!551 = !{!406, !502}
!552 = !DILocalVariable(name: "seq", arg: 1, scope: !549, file: !77, line: 48, type: !502)
!553 = !DILocation(line: 48, column: 32, scope: !549)
!554 = !DILocalVariable(name: "count", scope: !549, file: !77, line: 50, type: !406)
!555 = !DILocation(line: 50, column: 16, scope: !549)
!556 = !DILocation(line: 50, column: 44, scope: !549)
!557 = !DILocation(line: 50, column: 49, scope: !549)
!558 = !DILocation(line: 50, column: 24, scope: !549)
!559 = !DILocation(line: 51, column: 5, scope: !549)
!560 = !DILocation(line: 51, column: 12, scope: !549)
!561 = !DILocation(line: 52, column: 42, scope: !562)
!562 = distinct !DILexicalBlock(scope: !549, file: !77, line: 51, column: 28)
!563 = !DILocation(line: 52, column: 47, scope: !562)
!564 = !DILocation(line: 52, column: 57, scope: !562)
!565 = !DILocation(line: 52, column: 17, scope: !562)
!566 = !DILocation(line: 52, column: 15, scope: !562)
!567 = distinct !{!567, !559, !568, !220}
!568 = !DILocation(line: 53, column: 5, scope: !549)
!569 = !DILocation(line: 54, column: 5, scope: !570)
!570 = distinct !DILexicalBlock(scope: !571, file: !77, line: 54, column: 5)
!571 = distinct !DILexicalBlock(scope: !549, file: !77, line: 54, column: 5)
!572 = !DILocation(line: 54, column: 5, scope: !571)
!573 = !DILocation(line: 55, column: 12, scope: !549)
!574 = !DILocation(line: 55, column: 5, scope: !549)
!575 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !482, file: !482, line: 1110, type: !576, scopeLine: 1111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!576 = !DISubroutineType(types: !577)
!577 = !{!6, !485, !6, !6}
!578 = !DILocalVariable(name: "a", arg: 1, scope: !575, file: !482, line: 1110, type: !485)
!579 = !DILocation(line: 1110, column: 36, scope: !575)
!580 = !DILocalVariable(name: "e", arg: 2, scope: !575, file: !482, line: 1110, type: !6)
!581 = !DILocation(line: 1110, column: 49, scope: !575)
!582 = !DILocalVariable(name: "v", arg: 3, scope: !575, file: !482, line: 1110, type: !6)
!583 = !DILocation(line: 1110, column: 62, scope: !575)
!584 = !DILocalVariable(name: "exp", scope: !575, file: !482, line: 1112, type: !6)
!585 = !DILocation(line: 1112, column: 15, scope: !575)
!586 = !DILocation(line: 1112, column: 32, scope: !575)
!587 = !DILocation(line: 1113, column: 5, scope: !575)
!588 = !{i64 2147947739}
!589 = !DILocation(line: 1114, column: 34, scope: !575)
!590 = !DILocation(line: 1114, column: 37, scope: !575)
!591 = !DILocation(line: 1114, column: 58, scope: !575)
!592 = !DILocation(line: 1114, column: 5, scope: !575)
!593 = !DILocation(line: 1117, column: 5, scope: !575)
!594 = !{i64 2147947793}
!595 = !DILocation(line: 1118, column: 12, scope: !575)
!596 = !DILocation(line: 1118, column: 5, scope: !575)
!597 = distinct !DISubprogram(name: "vatomic_fence_rel", scope: !482, file: !482, line: 49, type: !136, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!598 = !DILocation(line: 51, column: 5, scope: !597)
!599 = !{i64 2147941779}
!600 = !DILocation(line: 53, column: 5, scope: !597)
!601 = !DILocation(line: 55, column: 5, scope: !597)
!602 = !{i64 2147941825}
!603 = !DILocation(line: 56, column: 1, scope: !597)
!604 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !482, file: !482, line: 186, type: !483, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!605 = !DILocalVariable(name: "a", arg: 1, scope: !604, file: !482, line: 186, type: !485)
!606 = !DILocation(line: 186, column: 33, scope: !604)
!607 = !DILocation(line: 188, column: 5, scope: !604)
!608 = !{i64 2147942459}
!609 = !DILocalVariable(name: "tmp", scope: !604, file: !482, line: 189, type: !6)
!610 = !DILocation(line: 189, column: 15, scope: !604)
!611 = !DILocation(line: 190, column: 10, scope: !604)
!612 = !DILocation(line: 190, column: 13, scope: !604)
!613 = !DILocation(line: 189, column: 32, scope: !604)
!614 = !DILocation(line: 191, column: 5, scope: !604)
!615 = !{i64 2147942505}
!616 = !DILocation(line: 192, column: 12, scope: !604)
!617 = !DILocation(line: 192, column: 5, scope: !604)
!618 = distinct !DISubprogram(name: "vatomic32_await_neq_acq", scope: !619, file: !619, line: 4253, type: !620, scopeLine: 4254, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!619 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!620 = !DISubroutineType(types: !621)
!621 = !{!6, !485, !6}
!622 = !DILocalVariable(name: "a", arg: 1, scope: !618, file: !619, line: 4253, type: !485)
!623 = !DILocation(line: 4253, column: 38, scope: !618)
!624 = !DILocalVariable(name: "c", arg: 2, scope: !618, file: !619, line: 4253, type: !6)
!625 = !DILocation(line: 4253, column: 51, scope: !618)
!626 = !DILocalVariable(name: "cur", scope: !618, file: !619, line: 4255, type: !6)
!627 = !DILocation(line: 4255, column: 15, scope: !618)
!628 = !DILocation(line: 4256, column: 5, scope: !629)
!629 = distinct !DILexicalBlock(scope: !618, file: !619, line: 4256, column: 5)
!630 = !DILocation(line: 4256, column: 5, scope: !631)
!631 = distinct !DILexicalBlock(scope: !629, file: !619, line: 4256, column: 5)
!632 = !DILocation(line: 4257, column: 9, scope: !633)
!633 = distinct !DILexicalBlock(scope: !631, file: !619, line: 4256, column: 59)
!634 = !DILocation(line: 4257, column: 9, scope: !635)
!635 = distinct !DILexicalBlock(scope: !633, file: !619, line: 4257, column: 9)
!636 = !DILocation(line: 4258, column: 5, scope: !633)
!637 = distinct !{!637, !628, !638, !220}
!638 = !DILocation(line: 4258, column: 5, scope: !629)
!639 = !DILocation(line: 4259, column: 12, scope: !618)
!640 = !DILocation(line: 4259, column: 5, scope: !618)
!641 = distinct !DISubprogram(name: "seqlock_release", scope: !77, file: !77, line: 113, type: !500, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!642 = !DILocalVariable(name: "seq", arg: 1, scope: !641, file: !77, line: 113, type: !502)
!643 = !DILocation(line: 113, column: 28, scope: !641)
!644 = !DILocalVariable(name: "cur_val", scope: !641, file: !77, line: 117, type: !406)
!645 = !DILocation(line: 117, column: 16, scope: !641)
!646 = !DILocation(line: 117, column: 46, scope: !641)
!647 = !DILocation(line: 117, column: 51, scope: !641)
!648 = !DILocation(line: 117, column: 26, scope: !641)
!649 = !DILocation(line: 118, column: 5, scope: !650)
!650 = distinct !DILexicalBlock(scope: !651, file: !77, line: 118, column: 5)
!651 = distinct !DILexicalBlock(scope: !641, file: !77, line: 118, column: 5)
!652 = !DILocation(line: 118, column: 5, scope: !651)
!653 = !DILocation(line: 119, column: 26, scope: !641)
!654 = !DILocation(line: 119, column: 31, scope: !641)
!655 = !DILocation(line: 119, column: 41, scope: !641)
!656 = !DILocation(line: 119, column: 49, scope: !641)
!657 = !DILocation(line: 119, column: 5, scope: !641)
!658 = !DILocation(line: 122, column: 1, scope: !641)
!659 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !482, file: !482, line: 446, type: !534, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!660 = !DILocalVariable(name: "a", arg: 1, scope: !659, file: !482, line: 446, type: !485)
!661 = !DILocation(line: 446, column: 34, scope: !659)
!662 = !DILocalVariable(name: "v", arg: 2, scope: !659, file: !482, line: 446, type: !6)
!663 = !DILocation(line: 446, column: 47, scope: !659)
!664 = !DILocation(line: 448, column: 5, scope: !659)
!665 = !{i64 2147943971}
!666 = !DILocation(line: 449, column: 23, scope: !659)
!667 = !DILocation(line: 449, column: 26, scope: !659)
!668 = !DILocation(line: 449, column: 30, scope: !659)
!669 = !DILocation(line: 449, column: 5, scope: !659)
!670 = !DILocation(line: 450, column: 5, scope: !659)
!671 = !{i64 2147944017}
!672 = !DILocation(line: 451, column: 1, scope: !659)
!673 = distinct !DISubprogram(name: "seqlock_rbegin", scope: !77, file: !77, line: 137, type: !550, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!674 = !DILocalVariable(name: "seq", arg: 1, scope: !673, file: !77, line: 137, type: !502)
!675 = !DILocation(line: 137, column: 27, scope: !673)
!676 = !DILocation(line: 139, column: 32, scope: !673)
!677 = !DILocation(line: 139, column: 12, scope: !673)
!678 = !DILocation(line: 139, column: 5, scope: !673)
!679 = distinct !DISubprogram(name: "seqlock_rend", scope: !77, file: !77, line: 154, type: !680, scopeLine: 155, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!680 = !DISubroutineType(types: !681)
!681 = !{!411, !502, !406}
!682 = !DILocalVariable(name: "seq", arg: 1, scope: !679, file: !77, line: 154, type: !502)
!683 = !DILocation(line: 154, column: 25, scope: !679)
!684 = !DILocalVariable(name: "sv", arg: 2, scope: !679, file: !77, line: 154, type: !406)
!685 = !DILocation(line: 154, column: 41, scope: !679)
!686 = !DILocation(line: 156, column: 5, scope: !687)
!687 = distinct !DILexicalBlock(scope: !688, file: !77, line: 156, column: 5)
!688 = distinct !DILexicalBlock(scope: !679, file: !77, line: 156, column: 5)
!689 = !DILocation(line: 156, column: 5, scope: !688)
!690 = !DILocation(line: 157, column: 5, scope: !679)
!691 = !DILocation(line: 160, column: 32, scope: !679)
!692 = !DILocation(line: 160, column: 37, scope: !679)
!693 = !DILocation(line: 160, column: 12, scope: !679)
!694 = !DILocation(line: 160, column: 50, scope: !679)
!695 = !DILocation(line: 160, column: 47, scope: !679)
!696 = !DILocation(line: 160, column: 5, scope: !679)
!697 = distinct !DISubprogram(name: "vatomic_fence_acq", scope: !482, file: !482, line: 34, type: !136, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!698 = !DILocation(line: 36, column: 5, scope: !697)
!699 = !{i64 2147941695}
!700 = !DILocation(line: 38, column: 5, scope: !697)
!701 = !DILocation(line: 40, column: 5, scope: !697)
!702 = !{i64 2147941741}
!703 = !DILocation(line: 41, column: 1, scope: !697)
!704 = distinct !DISubprogram(name: "seqlock_init", scope: !77, file: !77, line: 65, type: !500, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!705 = !DILocalVariable(name: "seq", arg: 1, scope: !704, file: !77, line: 65, type: !502)
!706 = !DILocation(line: 65, column: 25, scope: !704)
!707 = !DILocation(line: 67, column: 26, scope: !704)
!708 = !DILocation(line: 67, column: 31, scope: !704)
!709 = !DILocation(line: 67, column: 5, scope: !704)
!710 = !DILocation(line: 68, column: 1, scope: !704)
!711 = distinct !DISubprogram(name: "vatomic32_init", scope: !619, file: !619, line: 4190, type: !534, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!712 = !DILocalVariable(name: "a", arg: 1, scope: !711, file: !619, line: 4190, type: !485)
!713 = !DILocation(line: 4190, column: 29, scope: !711)
!714 = !DILocalVariable(name: "v", arg: 2, scope: !711, file: !619, line: 4190, type: !6)
!715 = !DILocation(line: 4190, column: 42, scope: !711)
!716 = !DILocation(line: 4192, column: 21, scope: !711)
!717 = !DILocation(line: 4192, column: 24, scope: !711)
!718 = !DILocation(line: 4192, column: 5, scope: !711)
!719 = !DILocation(line: 4193, column: 1, scope: !711)
!720 = distinct !DISubprogram(name: "vatomic32_write", scope: !482, file: !482, line: 433, type: !534, scopeLine: 434, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!721 = !DILocalVariable(name: "a", arg: 1, scope: !720, file: !482, line: 433, type: !485)
!722 = !DILocation(line: 433, column: 30, scope: !720)
!723 = !DILocalVariable(name: "v", arg: 2, scope: !720, file: !482, line: 433, type: !6)
!724 = !DILocation(line: 433, column: 43, scope: !720)
!725 = !DILocation(line: 435, column: 5, scope: !720)
!726 = !{i64 2147943887}
!727 = !DILocation(line: 436, column: 23, scope: !720)
!728 = !DILocation(line: 436, column: 26, scope: !720)
!729 = !DILocation(line: 436, column: 30, scope: !720)
!730 = !DILocation(line: 436, column: 5, scope: !720)
!731 = !DILocation(line: 437, column: 5, scope: !720)
!732 = !{i64 2147943933}
!733 = !DILocation(line: 438, column: 1, scope: !720)
