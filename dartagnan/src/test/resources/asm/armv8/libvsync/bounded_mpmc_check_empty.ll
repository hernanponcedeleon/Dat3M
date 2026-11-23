; ModuleID = '/opt/libvsync/test/queue/bounded_mpmc_check_empty.c'
source_filename = "/opt/libvsync/test/queue/bounded_mpmc_check_empty.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.bounded_mpmc_s = type { %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, ptr, i32 }
%struct.vatomic32_s = type { i32 }
%struct.xbo_s = type { i32, i32, i32, i32 }

@g_val = dso_local global [4 x i64] zeroinitializer, align 8, !dbg !0
@g_queue = dso_local global %struct.bounded_mpmc_s zeroinitializer, align 8, !dbg !78
@g_cs_x = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !99
@.str = private unnamed_addr constant [14 x i8] c"idx < (2 * 2)\00", align 1, !dbg !30
@.str.1 = private unnamed_addr constant [52 x i8] c"/opt/libvsync/test/queue/bounded_mpmc_check_empty.c\00", align 1, !dbg !37
@__PRETTY_FUNCTION__.reader = private unnamed_addr constant [21 x i8] c"void *reader(void *)\00", align 1, !dbg !42
@g_ret = dso_local global [4 x i64] zeroinitializer, align 8, !dbg !96
@.str.2 = private unnamed_addr constant [16 x i8] c"g_ret[idx] != 0\00", align 1, !dbg !48
@g_buf = dso_local global [4 x ptr] zeroinitializer, align 8, !dbg !73
@.str.3 = private unnamed_addr constant [17 x i8] c"found == (2 * 2)\00", align 1, !dbg !53
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [15 x i8] c"int main(void)\00", align 1, !dbg !58
@.str.4 = private unnamed_addr constant [13 x i8] c"x == (2 * 2)\00", align 1, !dbg !63
@.str.5 = private unnamed_addr constant [27 x i8] c"ret == QUEUE_BOUNDED_EMPTY\00", align 1, !dbg !68
@.str.6 = private unnamed_addr constant [15 x i8] c"buffer is NULL\00", align 1, !dbg !101
@.str.7 = private unnamed_addr constant [22 x i8] c"b && \22buffer is NULL\22\00", align 1, !dbg !104
@.str.8 = private unnamed_addr constant [49 x i8] c"/opt/libvsync/include/vsync/queue/bounded_mpmc.h\00", align 1, !dbg !109
@__PRETTY_FUNCTION__.bounded_mpmc_init = private unnamed_addr constant [61 x i8] c"void bounded_mpmc_init(bounded_mpmc_t *, void **, vuint32_t)\00", align 1, !dbg !114
@.str.9 = private unnamed_addr constant [19 x i8] c"buffer with 0 size\00", align 1, !dbg !119
@.str.10 = private unnamed_addr constant [31 x i8] c"s != 0 && \22buffer with 0 size\22\00", align 1, !dbg !124

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @sched_yield() #0 !dbg !137 {
  ret i32 0, !dbg !141
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @writer(ptr noundef %0) #0 !dbg !142 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca %struct.xbo_s, align 4
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !146, !DIExpression(), !147)
    #dbg_declare(ptr %3, !148, !DIExpression(), !149)
  %7 = load ptr, ptr %2, align 8, !dbg !150
  %8 = ptrtoint ptr %7 to i64, !dbg !151
  store i64 %8, ptr %3, align 8, !dbg !149
    #dbg_declare(ptr %4, !152, !DIExpression(), !161)
  call void @xbo_init(ptr noundef %4, i32 noundef 0, i32 noundef 100, i32 noundef 2), !dbg !162
    #dbg_declare(ptr %5, !163, !DIExpression(), !165)
  store i64 0, ptr %5, align 8, !dbg !165
  br label %9, !dbg !166

9:                                                ; preds = %31, %1
  %10 = load i64, ptr %5, align 8, !dbg !167
  %11 = icmp ult i64 %10, 2, !dbg !169
  br i1 %11, label %12, label %34, !dbg !170

12:                                               ; preds = %9
    #dbg_declare(ptr %6, !171, !DIExpression(), !173)
  %13 = load i64, ptr %3, align 8, !dbg !174
  %14 = mul i64 %13, 2, !dbg !175
  %15 = load i64, ptr %5, align 8, !dbg !176
  %16 = add i64 %14, %15, !dbg !177
  store i64 %16, ptr %6, align 8, !dbg !173
  %17 = load i64, ptr %3, align 8, !dbg !178
  %18 = mul i64 %17, 10, !dbg !179
  %19 = load i64, ptr %5, align 8, !dbg !180
  %20 = add i64 %18, %19, !dbg !181
  %21 = add i64 %20, 1, !dbg !182
  %22 = load i64, ptr %6, align 8, !dbg !183
  %23 = getelementptr inbounds [4 x i64], ptr @g_val, i64 0, i64 %22, !dbg !184
  store i64 %21, ptr %23, align 8, !dbg !185
  br label %24, !dbg !186

24:                                               ; preds = %29, %12
  %25 = load i64, ptr %6, align 8, !dbg !187
  %26 = getelementptr inbounds [4 x i64], ptr @g_val, i64 0, i64 %25, !dbg !188
  %27 = call i32 @bounded_mpmc_enq(ptr noundef @g_queue, ptr noundef %26), !dbg !189
  %28 = icmp ne i32 %27, 0, !dbg !190
  br i1 %28, label %29, label %30, !dbg !186

29:                                               ; preds = %24
  call void @verification_ignore(), !dbg !191
  br label %24, !dbg !186, !llvm.loop !193

30:                                               ; preds = %24
  call void @xbo_reset(ptr noundef %4), !dbg !196
  br label %31, !dbg !197

31:                                               ; preds = %30
  %32 = load i64, ptr %5, align 8, !dbg !198
  %33 = add i64 %32, 1, !dbg !198
  store i64 %33, ptr %5, align 8, !dbg !198
  br label %9, !dbg !199, !llvm.loop !200

34:                                               ; preds = %9
  ret ptr null, !dbg !202
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @xbo_init(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #0 !dbg !203 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
    #dbg_declare(ptr %5, !207, !DIExpression(), !208)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !209, !DIExpression(), !210)
  store i32 %2, ptr %7, align 4
    #dbg_declare(ptr %7, !211, !DIExpression(), !212)
  store i32 %3, ptr %8, align 4
    #dbg_declare(ptr %8, !213, !DIExpression(), !214)
  ret void, !dbg !215
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @bounded_mpmc_enq(ptr noundef %0, ptr noundef %1) #0 !dbg !216 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !221, !DIExpression(), !222)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !223, !DIExpression(), !224)
    #dbg_declare(ptr %6, !225, !DIExpression(), !226)
    #dbg_declare(ptr %7, !227, !DIExpression(), !228)
  %8 = load ptr, ptr %4, align 8, !dbg !229
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 0, !dbg !230
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !231
  store i32 %10, ptr %6, align 4, !dbg !232
  %11 = load i32, ptr %6, align 4, !dbg !233
  %12 = load ptr, ptr %4, align 8, !dbg !235
  %13 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %12, i32 0, i32 3, !dbg !236
  %14 = call i32 @vatomic32_read_rlx(ptr noundef %13), !dbg !237
  %15 = sub i32 %11, %14, !dbg !238
  %16 = load ptr, ptr %4, align 8, !dbg !239
  %17 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %16, i32 0, i32 5, !dbg !240
  %18 = load i32, ptr %17, align 8, !dbg !240
  %19 = icmp eq i32 %15, %18, !dbg !241
  br i1 %19, label %20, label %21, !dbg !242

20:                                               ; preds = %2
  store i32 1, ptr %3, align 4, !dbg !243
  br label %51, !dbg !243

21:                                               ; preds = %2
  %22 = load i32, ptr %6, align 4, !dbg !245
  %23 = add i32 %22, 1, !dbg !246
  store i32 %23, ptr %7, align 4, !dbg !247
  %24 = load ptr, ptr %4, align 8, !dbg !248
  %25 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %24, i32 0, i32 0, !dbg !250
  %26 = load i32, ptr %6, align 4, !dbg !251
  %27 = load i32, ptr %7, align 4, !dbg !252
  %28 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %25, i32 noundef %26, i32 noundef %27), !dbg !253
  %29 = load i32, ptr %6, align 4, !dbg !254
  %30 = icmp ne i32 %28, %29, !dbg !255
  br i1 %30, label %31, label %32, !dbg !256

31:                                               ; preds = %21
  store i32 3, ptr %3, align 4, !dbg !257
  br label %51, !dbg !257

32:                                               ; preds = %21
  %33 = load ptr, ptr %5, align 8, !dbg !259
  %34 = load ptr, ptr %4, align 8, !dbg !260
  %35 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %34, i32 0, i32 4, !dbg !261
  %36 = load ptr, ptr %35, align 8, !dbg !261
  %37 = load i32, ptr %6, align 4, !dbg !262
  %38 = load ptr, ptr %4, align 8, !dbg !263
  %39 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %38, i32 0, i32 5, !dbg !264
  %40 = load i32, ptr %39, align 8, !dbg !264
  %41 = urem i32 %37, %40, !dbg !265
  %42 = zext i32 %41 to i64, !dbg !260
  %43 = getelementptr inbounds ptr, ptr %36, i64 %42, !dbg !260
  store ptr %33, ptr %43, align 8, !dbg !266
  %44 = load ptr, ptr %4, align 8, !dbg !267
  %45 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %44, i32 0, i32 1, !dbg !268
  %46 = load i32, ptr %6, align 4, !dbg !269
  %47 = call i32 @vatomic32_await_eq_acq(ptr noundef %45, i32 noundef %46), !dbg !270
  %48 = load ptr, ptr %4, align 8, !dbg !271
  %49 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %48, i32 0, i32 1, !dbg !272
  %50 = load i32, ptr %7, align 4, !dbg !273
  call void @vatomic32_write_rel(ptr noundef %49, i32 noundef %50), !dbg !274
  store i32 0, ptr %3, align 4, !dbg !275
  br label %51, !dbg !275

51:                                               ; preds = %32, %31, %20
  %52 = load i32, ptr %3, align 4, !dbg !276
  ret i32 %52, !dbg !276
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_ignore() #0 !dbg !277 {
  call void @__VERIFIER_assume(i32 noundef 0), !dbg !281
  ret void, !dbg !282
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @xbo_reset(ptr noundef %0) #0 !dbg !283 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !286, !DIExpression(), !287)
  ret void, !dbg !288
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @reader(ptr noundef %0) #0 !dbg !289 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca %struct.xbo_s, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !290, !DIExpression(), !291)
    #dbg_declare(ptr %3, !292, !DIExpression(), !293)
  %7 = load ptr, ptr %2, align 8, !dbg !294
  %8 = ptrtoint ptr %7 to i64, !dbg !295
  store i64 %8, ptr %3, align 8, !dbg !293
  br label %9, !dbg !296

9:                                                ; preds = %1
  br label %10, !dbg !297

10:                                               ; preds = %9
  %11 = load i64, ptr %3, align 8, !dbg !299
  br label %12, !dbg !299

12:                                               ; preds = %10
  br label %13, !dbg !301

13:                                               ; preds = %12
  br label %14, !dbg !299

14:                                               ; preds = %13
  br label %15, !dbg !297

15:                                               ; preds = %14
    #dbg_declare(ptr %4, !303, !DIExpression(), !304)
  call void @xbo_init(ptr noundef %4, i32 noundef 0, i32 noundef 100, i32 noundef 2), !dbg !305
  br label %16, !dbg !306

16:                                               ; preds = %41, %15
    #dbg_declare(ptr %5, !307, !DIExpression(), !309)
  store ptr null, ptr %5, align 8, !dbg !309
  %17 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %5), !dbg !310
  %18 = icmp eq i32 %17, 0, !dbg !312
  br i1 %18, label %19, label %39, !dbg !313

19:                                               ; preds = %16
    #dbg_declare(ptr %6, !314, !DIExpression(), !316)
  %20 = call i32 @vatomic32_get_inc_rlx(ptr noundef @g_cs_x), !dbg !317
  store i32 %20, ptr %6, align 4, !dbg !316
  %21 = load i32, ptr %6, align 4, !dbg !318
  %22 = icmp ult i32 %21, 4, !dbg !318
  br i1 %22, label %23, label %24, !dbg !321

23:                                               ; preds = %19
  br label %25, !dbg !321

24:                                               ; preds = %19
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 86, ptr noundef @__PRETTY_FUNCTION__.reader) #4, !dbg !318
  unreachable, !dbg !318

25:                                               ; preds = %23
  %26 = load ptr, ptr %5, align 8, !dbg !322
  %27 = load i64, ptr %26, align 8, !dbg !323
  %28 = load i32, ptr %6, align 4, !dbg !324
  %29 = zext i32 %28 to i64, !dbg !325
  %30 = getelementptr inbounds [4 x i64], ptr @g_ret, i64 0, i64 %29, !dbg !325
  store i64 %27, ptr %30, align 8, !dbg !326
  %31 = load i32, ptr %6, align 4, !dbg !327
  %32 = zext i32 %31 to i64, !dbg !327
  %33 = getelementptr inbounds [4 x i64], ptr @g_ret, i64 0, i64 %32, !dbg !327
  %34 = load i64, ptr %33, align 8, !dbg !327
  %35 = icmp ne i64 %34, 0, !dbg !327
  br i1 %35, label %36, label %37, !dbg !330

36:                                               ; preds = %25
  br label %38, !dbg !330

37:                                               ; preds = %25
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 88, ptr noundef @__PRETTY_FUNCTION__.reader) #4, !dbg !327
  unreachable, !dbg !327

38:                                               ; preds = %36
  br label %40, !dbg !331

39:                                               ; preds = %16
  call void @verification_ignore(), !dbg !332
  br label %40

40:                                               ; preds = %39, %38
  call void @xbo_reset(ptr noundef %4), !dbg !334
  br label %41, !dbg !335

41:                                               ; preds = %40
  %42 = call i32 @vatomic32_read_rlx(ptr noundef @g_cs_x), !dbg !336
  %43 = icmp ne i32 %42, 4, !dbg !337
  br i1 %43, label %16, label %44, !dbg !335, !llvm.loop !338

44:                                               ; preds = %41
  ret ptr null, !dbg !340
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @bounded_mpmc_deq(ptr noundef %0, ptr noundef %1) #0 !dbg !341 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !344, !DIExpression(), !345)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !346, !DIExpression(), !347)
    #dbg_declare(ptr %6, !348, !DIExpression(), !349)
    #dbg_declare(ptr %7, !350, !DIExpression(), !351)
  %8 = load ptr, ptr %4, align 8, !dbg !352
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 2, !dbg !353
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !354
  store i32 %10, ptr %6, align 4, !dbg !355
  %11 = load i32, ptr %6, align 4, !dbg !356
  %12 = add i32 %11, 1, !dbg !357
  store i32 %12, ptr %7, align 4, !dbg !358
  %13 = load i32, ptr %6, align 4, !dbg !359
  %14 = load ptr, ptr %4, align 8, !dbg !361
  %15 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %14, i32 0, i32 1, !dbg !362
  %16 = call i32 @vatomic32_read_acq(ptr noundef %15), !dbg !363
  %17 = icmp eq i32 %13, %16, !dbg !364
  br i1 %17, label %18, label %19, !dbg !365

18:                                               ; preds = %2
  store i32 2, ptr %3, align 4, !dbg !366
  br label %48, !dbg !366

19:                                               ; preds = %2
  %20 = load ptr, ptr %4, align 8, !dbg !368
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 2, !dbg !370
  %22 = load i32, ptr %6, align 4, !dbg !371
  %23 = load i32, ptr %7, align 4, !dbg !372
  %24 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %21, i32 noundef %22, i32 noundef %23), !dbg !373
  %25 = load i32, ptr %6, align 4, !dbg !374
  %26 = icmp ne i32 %24, %25, !dbg !375
  br i1 %26, label %27, label %28, !dbg !376

27:                                               ; preds = %19
  store i32 3, ptr %3, align 4, !dbg !377
  br label %48, !dbg !377

28:                                               ; preds = %19
  %29 = load ptr, ptr %4, align 8, !dbg !379
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 4, !dbg !380
  %31 = load ptr, ptr %30, align 8, !dbg !380
  %32 = load i32, ptr %6, align 4, !dbg !381
  %33 = load ptr, ptr %4, align 8, !dbg !382
  %34 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %33, i32 0, i32 5, !dbg !383
  %35 = load i32, ptr %34, align 8, !dbg !383
  %36 = urem i32 %32, %35, !dbg !384
  %37 = zext i32 %36 to i64, !dbg !379
  %38 = getelementptr inbounds ptr, ptr %31, i64 %37, !dbg !379
  %39 = load ptr, ptr %38, align 8, !dbg !379
  %40 = load ptr, ptr %5, align 8, !dbg !385
  store ptr %39, ptr %40, align 8, !dbg !386
  %41 = load ptr, ptr %4, align 8, !dbg !387
  %42 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %41, i32 0, i32 3, !dbg !388
  %43 = load i32, ptr %6, align 4, !dbg !389
  %44 = call i32 @vatomic32_await_eq_rlx(ptr noundef %42, i32 noundef %43), !dbg !390
  %45 = load ptr, ptr %4, align 8, !dbg !391
  %46 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %45, i32 0, i32 3, !dbg !392
  %47 = load i32, ptr %7, align 4, !dbg !393
  call void @vatomic32_write_rel(ptr noundef %46, i32 noundef %47), !dbg !394
  store i32 0, ptr %3, align 4, !dbg !395
  br label %48, !dbg !395

48:                                               ; preds = %28, %27, %18
  %49 = load i32, ptr %3, align 4, !dbg !396
  ret i32 %49, !dbg !396
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_get_inc_rlx(ptr noundef %0) #0 !dbg !397 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !402, !DIExpression(), !403)
  %3 = load ptr, ptr %2, align 8, !dbg !404
  %4 = call i32 @vatomic32_get_add_rlx(ptr noundef %3, i32 noundef 1), !dbg !405
  ret i32 %4, !dbg !406
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !407 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !413, !DIExpression(), !414)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !415, !srcloc !416
    #dbg_declare(ptr %3, !417, !DIExpression(), !418)
  %5 = load ptr, ptr %2, align 8, !dbg !419
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !420
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !421
  store i32 %7, ptr %4, align 4, !dbg !421
  %8 = load i32, ptr %4, align 4, !dbg !421
  store i32 %8, ptr %3, align 4, !dbg !418
  call void asm sideeffect "", "~{memory}"() #5, !dbg !422, !srcloc !423
  %9 = load i32, ptr %3, align 4, !dbg !424
  ret i32 %9, !dbg !425
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !426 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @bounded_mpmc_init(ptr noundef @g_queue, ptr noundef @g_buf, i32 noundef 4), !dbg !427
    #dbg_declare(ptr %2, !428, !DIExpression(), !432)
    #dbg_declare(ptr %3, !433, !DIExpression(), !435)
  store i64 0, ptr %3, align 8, !dbg !435
  br label %12, !dbg !436

12:                                               ; preds = %21, %0
  %13 = load i64, ptr %3, align 8, !dbg !437
  %14 = icmp ult i64 %13, 2, !dbg !439
  br i1 %14, label %15, label %24, !dbg !440

15:                                               ; preds = %12
  %16 = load i64, ptr %3, align 8, !dbg !441
  %17 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %16, !dbg !443
  %18 = load i64, ptr %3, align 8, !dbg !444
  %19 = inttoptr i64 %18 to ptr, !dbg !445
  %20 = call i32 @pthread_create(ptr noundef %17, ptr noundef null, ptr noundef @writer, ptr noundef %19) #5, !dbg !446
  br label %21, !dbg !447

21:                                               ; preds = %15
  %22 = load i64, ptr %3, align 8, !dbg !448
  %23 = add i64 %22, 1, !dbg !448
  store i64 %23, ptr %3, align 8, !dbg !448
  br label %12, !dbg !449, !llvm.loop !450

24:                                               ; preds = %12
    #dbg_declare(ptr %4, !452, !DIExpression(), !454)
  store i64 0, ptr %4, align 8, !dbg !454
  br label %25, !dbg !455

25:                                               ; preds = %35, %24
  %26 = load i64, ptr %4, align 8, !dbg !456
  %27 = icmp ult i64 %26, 2, !dbg !458
  br i1 %27, label %28, label %38, !dbg !459

28:                                               ; preds = %25
  %29 = load i64, ptr %4, align 8, !dbg !460
  %30 = add i64 2, %29, !dbg !462
  %31 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %30, !dbg !463
  %32 = load i64, ptr %4, align 8, !dbg !464
  %33 = inttoptr i64 %32 to ptr, !dbg !465
  %34 = call i32 @pthread_create(ptr noundef %31, ptr noundef null, ptr noundef @reader, ptr noundef %33) #5, !dbg !466
  br label %35, !dbg !467

35:                                               ; preds = %28
  %36 = load i64, ptr %4, align 8, !dbg !468
  %37 = add i64 %36, 1, !dbg !468
  store i64 %37, ptr %4, align 8, !dbg !468
  br label %25, !dbg !469, !llvm.loop !470

38:                                               ; preds = %25
    #dbg_declare(ptr %5, !472, !DIExpression(), !474)
  store i64 0, ptr %5, align 8, !dbg !474
  br label %39, !dbg !475

39:                                               ; preds = %47, %38
  %40 = load i64, ptr %5, align 8, !dbg !476
  %41 = icmp ult i64 %40, 4, !dbg !478
  br i1 %41, label %42, label %50, !dbg !479

42:                                               ; preds = %39
  %43 = load i64, ptr %5, align 8, !dbg !480
  %44 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %43, !dbg !482
  %45 = load i64, ptr %44, align 8, !dbg !482
  %46 = call i32 @pthread_join(i64 noundef %45, ptr noundef null), !dbg !483
  br label %47, !dbg !484

47:                                               ; preds = %42
  %48 = load i64, ptr %5, align 8, !dbg !485
  %49 = add i64 %48, 1, !dbg !485
  store i64 %49, ptr %5, align 8, !dbg !485
  br label %39, !dbg !486, !llvm.loop !487

50:                                               ; preds = %39
    #dbg_declare(ptr %6, !489, !DIExpression(), !490)
  store i32 0, ptr %6, align 4, !dbg !490
    #dbg_declare(ptr %7, !491, !DIExpression(), !493)
  store i32 0, ptr %7, align 4, !dbg !493
  br label %51, !dbg !494

51:                                               ; preds = %79, %50
  %52 = load i32, ptr %7, align 4, !dbg !495
  %53 = icmp slt i32 %52, 4, !dbg !497
  br i1 %53, label %54, label %82, !dbg !498

54:                                               ; preds = %51
    #dbg_declare(ptr %8, !499, !DIExpression(), !502)
  store i32 0, ptr %8, align 4, !dbg !502
  br label %55, !dbg !503

55:                                               ; preds = %75, %54
  %56 = load i32, ptr %8, align 4, !dbg !504
  %57 = icmp slt i32 %56, 4, !dbg !506
  br i1 %57, label %58, label %78, !dbg !507

58:                                               ; preds = %55
  %59 = load i32, ptr %7, align 4, !dbg !508
  %60 = sext i32 %59 to i64, !dbg !511
  %61 = getelementptr inbounds [4 x i64], ptr @g_val, i64 0, i64 %60, !dbg !511
  %62 = load i64, ptr %61, align 8, !dbg !511
  %63 = load i32, ptr %8, align 4, !dbg !512
  %64 = sext i32 %63 to i64, !dbg !513
  %65 = getelementptr inbounds [4 x i64], ptr @g_ret, i64 0, i64 %64, !dbg !513
  %66 = load i64, ptr %65, align 8, !dbg !513
  %67 = icmp eq i64 %62, %66, !dbg !514
  br i1 %67, label %68, label %74, !dbg !515

68:                                               ; preds = %58
  %69 = load i32, ptr %7, align 4, !dbg !516
  %70 = sext i32 %69 to i64, !dbg !518
  %71 = getelementptr inbounds [4 x i64], ptr @g_val, i64 0, i64 %70, !dbg !518
  store i64 16777215, ptr %71, align 8, !dbg !519
  %72 = load i32, ptr %6, align 4, !dbg !520
  %73 = add nsw i32 %72, 1, !dbg !520
  store i32 %73, ptr %6, align 4, !dbg !520
  br label %78, !dbg !521

74:                                               ; preds = %58
  br label %75, !dbg !522

75:                                               ; preds = %74
  %76 = load i32, ptr %8, align 4, !dbg !523
  %77 = add nsw i32 %76, 1, !dbg !523
  store i32 %77, ptr %8, align 4, !dbg !523
  br label %55, !dbg !524, !llvm.loop !525

78:                                               ; preds = %68, %55
  br label %79, !dbg !527

79:                                               ; preds = %78
  %80 = load i32, ptr %7, align 4, !dbg !528
  %81 = add nsw i32 %80, 1, !dbg !528
  store i32 %81, ptr %7, align 4, !dbg !528
  br label %51, !dbg !529, !llvm.loop !530

82:                                               ; preds = %51
  %83 = load i32, ptr %6, align 4, !dbg !532
  %84 = icmp eq i32 %83, 4, !dbg !532
  br i1 %84, label %85, label %86, !dbg !535

85:                                               ; preds = %82
  br label %87, !dbg !535

86:                                               ; preds = %82
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 128, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !532
  unreachable, !dbg !532

87:                                               ; preds = %85
    #dbg_declare(ptr %9, !536, !DIExpression(), !537)
  %88 = call i32 @vatomic32_read(ptr noundef @g_cs_x), !dbg !538
  store i32 %88, ptr %9, align 4, !dbg !537
  %89 = load i32, ptr %9, align 4, !dbg !539
  %90 = icmp eq i32 %89, 4, !dbg !539
  br i1 %90, label %91, label %92, !dbg !542

91:                                               ; preds = %87
  br label %93, !dbg !542

92:                                               ; preds = %87
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 130, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !539
  unreachable, !dbg !539

93:                                               ; preds = %91
    #dbg_declare(ptr %10, !543, !DIExpression(), !544)
  store ptr null, ptr %10, align 8, !dbg !544
    #dbg_declare(ptr %11, !545, !DIExpression(), !546)
  %94 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %10), !dbg !547
  store i32 %94, ptr %11, align 4, !dbg !546
  %95 = load i32, ptr %11, align 4, !dbg !548
  %96 = icmp eq i32 %95, 2, !dbg !548
  br i1 %96, label %97, label %98, !dbg !551

97:                                               ; preds = %93
  br label %99, !dbg !551

98:                                               ; preds = %93
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.1, i32 noundef 134, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !548
  unreachable, !dbg !548

99:                                               ; preds = %97
  br label %100, !dbg !552

100:                                              ; preds = %99
  br label %101, !dbg !553

101:                                              ; preds = %100
  %102 = load ptr, ptr %10, align 8, !dbg !555
  br label %103, !dbg !555

103:                                              ; preds = %101
  %104 = load i32, ptr %11, align 4, !dbg !557
  br label %105, !dbg !557

105:                                              ; preds = %103
  %106 = load i32, ptr %9, align 4, !dbg !559
  br label %107, !dbg !559

107:                                              ; preds = %105
  br label %108, !dbg !561

108:                                              ; preds = %107
  br label %109, !dbg !559

109:                                              ; preds = %108
  br label %110, !dbg !557

110:                                              ; preds = %109
  br label %111, !dbg !555

111:                                              ; preds = %110
  br label %112, !dbg !553

112:                                              ; preds = %111
  ret i32 0, !dbg !563
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @bounded_mpmc_init(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !564 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !567, !DIExpression(), !568)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !569, !DIExpression(), !570)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !571, !DIExpression(), !572)
  %7 = load ptr, ptr %5, align 8, !dbg !573
  %8 = icmp ne ptr %7, null, !dbg !573
  br i1 %8, label %9, label %11, !dbg !573

9:                                                ; preds = %3
  br i1 true, label %10, label %11, !dbg !576

10:                                               ; preds = %9
  br label %12, !dbg !576

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.7, ptr noundef @.str.8, i32 noundef 52, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #4, !dbg !573
  unreachable, !dbg !573

12:                                               ; preds = %10
  %13 = load i32, ptr %6, align 4, !dbg !577
  %14 = icmp ne i32 %13, 0, !dbg !577
  br i1 %14, label %15, label %17, !dbg !577

15:                                               ; preds = %12
  br i1 true, label %16, label %17, !dbg !580

16:                                               ; preds = %15
  br label %18, !dbg !580

17:                                               ; preds = %15, %12
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.8, i32 noundef 53, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #4, !dbg !577
  unreachable, !dbg !577

18:                                               ; preds = %16
  %19 = load ptr, ptr %5, align 8, !dbg !581
  %20 = load ptr, ptr %4, align 8, !dbg !582
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 4, !dbg !583
  store ptr %19, ptr %21, align 8, !dbg !584
  %22 = load i32, ptr %6, align 4, !dbg !585
  %23 = load ptr, ptr %4, align 8, !dbg !586
  %24 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %23, i32 0, i32 5, !dbg !587
  store i32 %22, ptr %24, align 8, !dbg !588
  %25 = load ptr, ptr %4, align 8, !dbg !589
  %26 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %25, i32 0, i32 2, !dbg !590
  call void @vatomic32_init(ptr noundef %26, i32 noundef 0), !dbg !591
  %27 = load ptr, ptr %4, align 8, !dbg !592
  %28 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %27, i32 0, i32 3, !dbg !593
  call void @vatomic32_init(ptr noundef %28, i32 noundef 0), !dbg !594
  %29 = load ptr, ptr %4, align 8, !dbg !595
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 0, !dbg !596
  call void @vatomic32_init(ptr noundef %30, i32 noundef 0), !dbg !597
  %31 = load ptr, ptr %4, align 8, !dbg !598
  %32 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %31, i32 0, i32 1, !dbg !599
  call void @vatomic32_init(ptr noundef %32, i32 noundef 0), !dbg !600
  ret void, !dbg !601
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read(ptr noundef %0) #0 !dbg !602 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !603, !DIExpression(), !604)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !605, !srcloc !606
    #dbg_declare(ptr %3, !607, !DIExpression(), !608)
  %5 = load ptr, ptr %2, align 8, !dbg !609
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !610
  %7 = load atomic i32, ptr %6 seq_cst, align 4, !dbg !611
  store i32 %7, ptr %4, align 4, !dbg !611
  %8 = load i32, ptr %4, align 4, !dbg !611
  store i32 %8, ptr %3, align 4, !dbg !608
  call void asm sideeffect "", "~{memory}"() #5, !dbg !612, !srcloc !613
  %9 = load i32, ptr %3, align 4, !dbg !614
  ret i32 %9, !dbg !615
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !616 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !617, !DIExpression(), !618)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !619, !srcloc !620
    #dbg_declare(ptr %3, !621, !DIExpression(), !622)
  %5 = load ptr, ptr %2, align 8, !dbg !623
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !624
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !625
  store i32 %7, ptr %4, align 4, !dbg !625
  %8 = load i32, ptr %4, align 4, !dbg !625
  store i32 %8, ptr %3, align 4, !dbg !622
  call void asm sideeffect "", "~{memory}"() #5, !dbg !626, !srcloc !627
  %9 = load i32, ptr %3, align 4, !dbg !628
  ret i32 %9, !dbg !629
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_rel(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !630 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !633, !DIExpression(), !634)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !635, !DIExpression(), !636)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !637, !DIExpression(), !638)
    #dbg_declare(ptr %7, !639, !DIExpression(), !640)
  %10 = load i32, ptr %5, align 4, !dbg !641
  store i32 %10, ptr %7, align 4, !dbg !640
  call void asm sideeffect "", "~{memory}"() #5, !dbg !642, !srcloc !643
  %11 = load ptr, ptr %4, align 8, !dbg !644
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !645
  %13 = load i32, ptr %6, align 4, !dbg !646
  store i32 %13, ptr %8, align 4, !dbg !647
  %14 = load i32, ptr %7, align 4, !dbg !647
  %15 = load i32, ptr %8, align 4, !dbg !647
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 release monotonic, align 4, !dbg !647
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !647
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !647
  br i1 %18, label %20, label %19, !dbg !647

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !647
  br label %20, !dbg !647

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !647
  store i8 %21, ptr %9, align 1, !dbg !647
  %22 = load i8, ptr %9, align 1, !dbg !647
  %23 = trunc i8 %22 to i1, !dbg !647
  call void asm sideeffect "", "~{memory}"() #5, !dbg !648, !srcloc !649
  %24 = load i32, ptr %7, align 4, !dbg !650
  ret i32 %24, !dbg !651
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !652 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !655, !DIExpression(), !656)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !657, !DIExpression(), !658)
    #dbg_declare(ptr %5, !659, !DIExpression(), !660)
  %8 = load i32, ptr %4, align 4, !dbg !661
  store i32 %8, ptr %5, align 4, !dbg !660
    #dbg_declare(ptr %6, !662, !DIExpression(), !663)
  store i32 0, ptr %6, align 4, !dbg !663
    #dbg_declare(ptr %7, !664, !DIExpression(), !666)
  store i32 0, ptr %7, align 4, !dbg !666
  br label %9, !dbg !666

9:                                                ; preds = %19, %2
  %10 = load ptr, ptr %3, align 8, !dbg !667
  %11 = call i32 @vatomic32_read_acq(ptr noundef %10), !dbg !667
  store i32 %11, ptr %6, align 4, !dbg !667
  %12 = load i32, ptr %4, align 4, !dbg !667
  %13 = icmp ne i32 %11, %12, !dbg !667
  %14 = zext i1 %13 to i32, !dbg !667
  store i32 %14, ptr %7, align 4, !dbg !667
  %15 = load i32, ptr %7, align 4, !dbg !667
  %16 = icmp ne i32 %15, 0, !dbg !666
  br i1 %16, label %17, label %21, !dbg !666

17:                                               ; preds = %9
  br label %18, !dbg !669

18:                                               ; preds = %17
  br label %19, !dbg !671

19:                                               ; preds = %18
  %20 = load i32, ptr %6, align 4, !dbg !673
  store i32 %20, ptr %5, align 4, !dbg !674
  br label %9, !dbg !667, !llvm.loop !675

21:                                               ; preds = %9
  %22 = load i32, ptr %5, align 4, !dbg !677
  ret i32 %22, !dbg !678
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !679 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !682, !DIExpression(), !683)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !684, !DIExpression(), !685)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !686, !srcloc !687
  %6 = load ptr, ptr %3, align 8, !dbg !688
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !689
  %8 = load i32, ptr %4, align 4, !dbg !690
  store i32 %8, ptr %5, align 4, !dbg !691
  %9 = load i32, ptr %5, align 4, !dbg !691
  store atomic i32 %9, ptr %7 release, align 4, !dbg !691
  call void asm sideeffect "", "~{memory}"() #5, !dbg !692, !srcloc !693
  ret void, !dbg !694
}

declare void @__VERIFIER_assume(i32 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !695 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !696, !DIExpression(), !697)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !698, !DIExpression(), !699)
    #dbg_declare(ptr %5, !700, !DIExpression(), !701)
  %8 = load i32, ptr %4, align 4, !dbg !702
  store i32 %8, ptr %5, align 4, !dbg !701
    #dbg_declare(ptr %6, !703, !DIExpression(), !704)
  store i32 0, ptr %6, align 4, !dbg !704
    #dbg_declare(ptr %7, !705, !DIExpression(), !707)
  store i32 0, ptr %7, align 4, !dbg !707
  br label %9, !dbg !707

9:                                                ; preds = %19, %2
  %10 = load ptr, ptr %3, align 8, !dbg !708
  %11 = call i32 @vatomic32_read_rlx(ptr noundef %10), !dbg !708
  store i32 %11, ptr %6, align 4, !dbg !708
  %12 = load i32, ptr %4, align 4, !dbg !708
  %13 = icmp ne i32 %11, %12, !dbg !708
  %14 = zext i1 %13 to i32, !dbg !708
  store i32 %14, ptr %7, align 4, !dbg !708
  %15 = load i32, ptr %7, align 4, !dbg !708
  %16 = icmp ne i32 %15, 0, !dbg !707
  br i1 %16, label %17, label %21, !dbg !707

17:                                               ; preds = %9
  br label %18, !dbg !710

18:                                               ; preds = %17
  br label %19, !dbg !712

19:                                               ; preds = %18
  %20 = load i32, ptr %6, align 4, !dbg !714
  store i32 %20, ptr %5, align 4, !dbg !715
  br label %9, !dbg !708, !llvm.loop !716

21:                                               ; preds = %9
  %22 = load i32, ptr %5, align 4, !dbg !718
  ret i32 %22, !dbg !719
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_get_add_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !720 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !723, !DIExpression(), !724)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !725, !DIExpression(), !726)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !727, !srcloc !728
    #dbg_declare(ptr %5, !729, !DIExpression(), !730)
  %8 = load ptr, ptr %3, align 8, !dbg !731
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !732
  %10 = load i32, ptr %4, align 4, !dbg !733
  store i32 %10, ptr %6, align 4, !dbg !734
  %11 = load i32, ptr %6, align 4, !dbg !734
  %12 = atomicrmw add ptr %9, i32 %11 monotonic, align 4, !dbg !734
  store i32 %12, ptr %7, align 4, !dbg !734
  %13 = load i32, ptr %7, align 4, !dbg !734
  store i32 %13, ptr %5, align 4, !dbg !730
  call void asm sideeffect "", "~{memory}"() #5, !dbg !735, !srcloc !736
  %14 = load i32, ptr %5, align 4, !dbg !737
  ret i32 %14, !dbg !738
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !739 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !740, !DIExpression(), !741)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !742, !DIExpression(), !743)
  %5 = load ptr, ptr %3, align 8, !dbg !744
  %6 = load i32, ptr %4, align 4, !dbg !745
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !746
  ret void, !dbg !747
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !748 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !749, !DIExpression(), !750)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !751, !DIExpression(), !752)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !753, !srcloc !754
  %6 = load ptr, ptr %3, align 8, !dbg !755
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !756
  %8 = load i32, ptr %4, align 4, !dbg !757
  store i32 %8, ptr %5, align 4, !dbg !758
  %9 = load i32, ptr %5, align 4, !dbg !758
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !758
  call void asm sideeffect "", "~{memory}"() #5, !dbg !759, !srcloc !760
  ret void, !dbg !761
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!129, !130, !131, !132, !133, !134, !135}
!llvm.ident = !{!136}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_val", scope: !2, file: !32, line: 49, type: !98, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !13, globals: !29, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/queue/bounded_mpmc_check_empty.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "43cfbe59d7427318501310d352f4747a")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 9, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "libvsync/include/vsync/queue/internal/bounded_ret.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7f91f7bb79cf6944507caf74a704b2fe")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12}
!9 = !DIEnumerator(name: "QUEUE_BOUNDED_OK", value: 0)
!10 = !DIEnumerator(name: "QUEUE_BOUNDED_FULL", value: 1)
!11 = !DIEnumerator(name: "QUEUE_BOUNDED_EMPTY", value: 2)
!12 = !DIEnumerator(name: "QUEUE_BOUNDED_AGAIN", value: 3)
!13 = !{!14, !19, !20, !24}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !15, line: 45, baseType: !16)
!15 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !17, line: 79, baseType: !18)
!17 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!18 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !15, line: 51, baseType: !22)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !23, line: 18, baseType: !18)
!23 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !15, line: 43, baseType: !25)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !26, line: 26, baseType: !27)
!26 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !28, line: 42, baseType: !7)
!28 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!29 = !{!30, !37, !42, !48, !53, !58, !63, !68, !73, !78, !0, !96, !99, !101, !104, !109, !114, !119, !124}
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !32, line: 86, type: !33, isLocal: true, isDefinition: true)
!32 = !DIFile(filename: "libvsync/test/queue/bounded_mpmc_check_empty.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "43cfbe59d7427318501310d352f4747a")
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 112, elements: !35)
!34 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!35 = !{!36}
!36 = !DISubrange(count: 14)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(scope: null, file: !32, line: 86, type: !39, isLocal: true, isDefinition: true)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 416, elements: !40)
!40 = !{!41}
!41 = !DISubrange(count: 52)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !32, line: 86, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 168, elements: !46)
!45 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !34)
!46 = !{!47}
!47 = !DISubrange(count: 21)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !32, line: 88, type: !50, isLocal: true, isDefinition: true)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 128, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 16)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !32, line: 128, type: !55, isLocal: true, isDefinition: true)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 136, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 17)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(scope: null, file: !32, line: 128, type: !60, isLocal: true, isDefinition: true)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 120, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 15)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !32, line: 130, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 104, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 13)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !32, line: 134, type: !70, isLocal: true, isDefinition: true)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 216, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 27)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(name: "g_buf", scope: !2, file: !32, line: 46, type: !75, isLocal: false, isDefinition: true)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 256, elements: !76)
!76 = !{!77}
!77 = !DISubrange(count: 4)
!78 = !DIGlobalVariableExpression(var: !79, expr: !DIExpression())
!79 = distinct !DIGlobalVariable(name: "g_queue", scope: !2, file: !32, line: 47, type: !80, isLocal: false, isDefinition: true)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_mpmc_t", file: !81, line: 40, baseType: !82)
!81 = !DIFile(filename: "libvsync/include/vsync/queue/bounded_mpmc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0ec10f013cd01e09b89287774515690b")
!82 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bounded_mpmc_s", file: !81, line: 31, size: 256, elements: !83)
!83 = !{!84, !90, !91, !92, !93, !95}
!84 = !DIDerivedType(tag: DW_TAG_member, name: "phead", scope: !82, file: !81, line: 32, baseType: !85, size: 32, align: 32)
!85 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !86, line: 35, baseType: !87)
!86 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!87 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !86, line: 33, size: 32, align: 32, elements: !88)
!88 = !{!89}
!89 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !87, file: !86, line: 34, baseType: !24, size: 32)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "ptail", scope: !82, file: !81, line: 33, baseType: !85, size: 32, align: 32, offset: 32)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "chead", scope: !82, file: !81, line: 35, baseType: !85, size: 32, align: 32, offset: 64)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "ctail", scope: !82, file: !81, line: 36, baseType: !85, size: 32, align: 32, offset: 96)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !82, file: !81, line: 38, baseType: !94, size: 64, offset: 128)
!94 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !82, file: !81, line: 39, baseType: !24, size: 32, offset: 192)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(name: "g_ret", scope: !2, file: !32, line: 50, type: !98, isLocal: false, isDefinition: true)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 256, elements: !76)
!99 = !DIGlobalVariableExpression(var: !100, expr: !DIExpression())
!100 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !32, line: 51, type: !85, isLocal: false, isDefinition: true)
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(scope: null, file: !81, line: 52, type: !103, isLocal: true, isDefinition: true)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 120, elements: !61)
!104 = !DIGlobalVariableExpression(var: !105, expr: !DIExpression())
!105 = distinct !DIGlobalVariable(scope: null, file: !81, line: 52, type: !106, isLocal: true, isDefinition: true)
!106 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 176, elements: !107)
!107 = !{!108}
!108 = !DISubrange(count: 22)
!109 = !DIGlobalVariableExpression(var: !110, expr: !DIExpression())
!110 = distinct !DIGlobalVariable(scope: null, file: !81, line: 52, type: !111, isLocal: true, isDefinition: true)
!111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 392, elements: !112)
!112 = !{!113}
!113 = !DISubrange(count: 49)
!114 = !DIGlobalVariableExpression(var: !115, expr: !DIExpression())
!115 = distinct !DIGlobalVariable(scope: null, file: !81, line: 52, type: !116, isLocal: true, isDefinition: true)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 488, elements: !117)
!117 = !{!118}
!118 = !DISubrange(count: 61)
!119 = !DIGlobalVariableExpression(var: !120, expr: !DIExpression())
!120 = distinct !DIGlobalVariable(scope: null, file: !81, line: 53, type: !121, isLocal: true, isDefinition: true)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 152, elements: !122)
!122 = !{!123}
!123 = !DISubrange(count: 19)
!124 = !DIGlobalVariableExpression(var: !125, expr: !DIExpression())
!125 = distinct !DIGlobalVariable(scope: null, file: !81, line: 53, type: !126, isLocal: true, isDefinition: true)
!126 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 248, elements: !127)
!127 = !{!128}
!128 = !DISubrange(count: 31)
!129 = !{i32 7, !"Dwarf Version", i32 5}
!130 = !{i32 2, !"Debug Info Version", i32 3}
!131 = !{i32 1, !"wchar_size", i32 4}
!132 = !{i32 8, !"PIC Level", i32 2}
!133 = !{i32 7, !"PIE Level", i32 2}
!134 = !{i32 7, !"uwtable", i32 2}
!135 = !{i32 7, !"frame-pointer", i32 1}
!136 = !{!"Debian clang version 19.1.7 (3+b1)"}
!137 = distinct !DISubprogram(name: "sched_yield", scope: !32, file: !32, line: 24, type: !138, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!138 = !DISubroutineType(types: !139)
!139 = !{!140}
!140 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!141 = !DILocation(line: 26, column: 5, scope: !137)
!142 = distinct !DISubprogram(name: "writer", scope: !32, file: !32, line: 54, type: !143, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !145)
!143 = !DISubroutineType(types: !144)
!144 = !{!19, !19}
!145 = !{}
!146 = !DILocalVariable(name: "arg", arg: 1, scope: !142, file: !32, line: 54, type: !19)
!147 = !DILocation(line: 54, column: 14, scope: !142)
!148 = !DILocalVariable(name: "tid", scope: !142, file: !32, line: 56, type: !14)
!149 = !DILocation(line: 56, column: 16, scope: !142)
!150 = !DILocation(line: 56, column: 34, scope: !142)
!151 = !DILocation(line: 56, column: 22, scope: !142)
!152 = !DILocalVariable(name: "xbo", scope: !142, file: !32, line: 58, type: !153)
!153 = !DIDerivedType(tag: DW_TAG_typedef, name: "xbo_t", file: !154, line: 49, baseType: !155)
!154 = !DIFile(filename: "libvsync/include/vsync/utils/xbo.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "84aa17cfb54b01dfe80c8934c3eb1805")
!155 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "xbo_s", file: !154, line: 45, size: 128, elements: !156)
!156 = !{!157, !158, !159, !160}
!157 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !155, file: !154, line: 46, baseType: !24, size: 32)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !155, file: !154, line: 46, baseType: !24, size: 32, offset: 32)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "factor", scope: !155, file: !154, line: 47, baseType: !24, size: 32, offset: 64)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !155, file: !154, line: 48, baseType: !24, size: 32, offset: 96)
!161 = !DILocation(line: 58, column: 11, scope: !142)
!162 = !DILocation(line: 59, column: 5, scope: !142)
!163 = !DILocalVariable(name: "i", scope: !164, file: !32, line: 61, type: !21)
!164 = distinct !DILexicalBlock(scope: !142, file: !32, line: 61, column: 5)
!165 = !DILocation(line: 61, column: 18, scope: !164)
!166 = !DILocation(line: 61, column: 10, scope: !164)
!167 = !DILocation(line: 61, column: 25, scope: !168)
!168 = distinct !DILexicalBlock(scope: !164, file: !32, line: 61, column: 5)
!169 = !DILocation(line: 61, column: 27, scope: !168)
!170 = !DILocation(line: 61, column: 5, scope: !164)
!171 = !DILocalVariable(name: "idx", scope: !172, file: !32, line: 62, type: !21)
!172 = distinct !DILexicalBlock(scope: !168, file: !32, line: 61, column: 42)
!173 = !DILocation(line: 62, column: 17, scope: !172)
!174 = !DILocation(line: 62, column: 23, scope: !172)
!175 = !DILocation(line: 62, column: 27, scope: !172)
!176 = !DILocation(line: 62, column: 38, scope: !172)
!177 = !DILocation(line: 62, column: 36, scope: !172)
!178 = !DILocation(line: 63, column: 23, scope: !172)
!179 = !DILocation(line: 63, column: 27, scope: !172)
!180 = !DILocation(line: 63, column: 42, scope: !172)
!181 = !DILocation(line: 63, column: 40, scope: !172)
!182 = !DILocation(line: 63, column: 44, scope: !172)
!183 = !DILocation(line: 63, column: 15, scope: !172)
!184 = !DILocation(line: 63, column: 9, scope: !172)
!185 = !DILocation(line: 63, column: 21, scope: !172)
!186 = !DILocation(line: 64, column: 9, scope: !172)
!187 = !DILocation(line: 64, column: 50, scope: !172)
!188 = !DILocation(line: 64, column: 44, scope: !172)
!189 = !DILocation(line: 64, column: 16, scope: !172)
!190 = !DILocation(line: 64, column: 56, scope: !172)
!191 = !DILocation(line: 66, column: 13, scope: !192)
!192 = distinct !DILexicalBlock(scope: !172, file: !32, line: 64, column: 77)
!193 = distinct !{!193, !186, !194, !195}
!194 = !DILocation(line: 67, column: 9, scope: !172)
!195 = !{!"llvm.loop.mustprogress"}
!196 = !DILocation(line: 68, column: 9, scope: !172)
!197 = !DILocation(line: 69, column: 5, scope: !172)
!198 = !DILocation(line: 61, column: 38, scope: !168)
!199 = !DILocation(line: 61, column: 5, scope: !168)
!200 = distinct !{!200, !170, !201, !195}
!201 = !DILocation(line: 69, column: 5, scope: !164)
!202 = !DILocation(line: 70, column: 5, scope: !142)
!203 = distinct !DISubprogram(name: "xbo_init", scope: !154, file: !154, line: 65, type: !204, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!204 = !DISubroutineType(types: !205)
!205 = !{null, !206, !24, !24, !24}
!206 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !153, size: 64)
!207 = !DILocalVariable(name: "xbo", arg: 1, scope: !203, file: !154, line: 65, type: !206)
!208 = !DILocation(line: 65, column: 17, scope: !203)
!209 = !DILocalVariable(name: "min", arg: 2, scope: !203, file: !154, line: 65, type: !24)
!210 = !DILocation(line: 65, column: 32, scope: !203)
!211 = !DILocalVariable(name: "max", arg: 3, scope: !203, file: !154, line: 65, type: !24)
!212 = !DILocation(line: 65, column: 47, scope: !203)
!213 = !DILocalVariable(name: "factor", arg: 4, scope: !203, file: !154, line: 65, type: !24)
!214 = !DILocation(line: 65, column: 62, scope: !203)
!215 = !DILocation(line: 72, column: 1, scope: !203)
!216 = distinct !DISubprogram(name: "bounded_mpmc_enq", scope: !81, file: !81, line: 75, type: !217, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!217 = !DISubroutineType(types: !218)
!218 = !{!219, !220, !19}
!219 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_ret_t", file: !6, line: 14, baseType: !5)
!220 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 64)
!221 = !DILocalVariable(name: "q", arg: 1, scope: !216, file: !81, line: 75, type: !220)
!222 = !DILocation(line: 75, column: 34, scope: !216)
!223 = !DILocalVariable(name: "v", arg: 2, scope: !216, file: !81, line: 75, type: !19)
!224 = !DILocation(line: 75, column: 43, scope: !216)
!225 = !DILocalVariable(name: "curr", scope: !216, file: !81, line: 77, type: !24)
!226 = !DILocation(line: 77, column: 15, scope: !216)
!227 = !DILocalVariable(name: "next", scope: !216, file: !81, line: 77, type: !24)
!228 = !DILocation(line: 77, column: 21, scope: !216)
!229 = !DILocation(line: 80, column: 32, scope: !216)
!230 = !DILocation(line: 80, column: 35, scope: !216)
!231 = !DILocation(line: 80, column: 12, scope: !216)
!232 = !DILocation(line: 80, column: 10, scope: !216)
!233 = !DILocation(line: 81, column: 9, scope: !234)
!234 = distinct !DILexicalBlock(scope: !216, file: !81, line: 81, column: 9)
!235 = !DILocation(line: 81, column: 36, scope: !234)
!236 = !DILocation(line: 81, column: 39, scope: !234)
!237 = !DILocation(line: 81, column: 16, scope: !234)
!238 = !DILocation(line: 81, column: 14, scope: !234)
!239 = !DILocation(line: 81, column: 49, scope: !234)
!240 = !DILocation(line: 81, column: 52, scope: !234)
!241 = !DILocation(line: 81, column: 46, scope: !234)
!242 = !DILocation(line: 81, column: 9, scope: !216)
!243 = !DILocation(line: 82, column: 9, scope: !244)
!244 = distinct !DILexicalBlock(scope: !234, file: !81, line: 81, column: 58)
!245 = !DILocation(line: 84, column: 12, scope: !216)
!246 = !DILocation(line: 84, column: 17, scope: !216)
!247 = !DILocation(line: 84, column: 10, scope: !216)
!248 = !DILocation(line: 85, column: 32, scope: !249)
!249 = distinct !DILexicalBlock(scope: !216, file: !81, line: 85, column: 9)
!250 = !DILocation(line: 85, column: 35, scope: !249)
!251 = !DILocation(line: 85, column: 42, scope: !249)
!252 = !DILocation(line: 85, column: 48, scope: !249)
!253 = !DILocation(line: 85, column: 9, scope: !249)
!254 = !DILocation(line: 85, column: 57, scope: !249)
!255 = !DILocation(line: 85, column: 54, scope: !249)
!256 = !DILocation(line: 85, column: 9, scope: !216)
!257 = !DILocation(line: 86, column: 9, scope: !258)
!258 = distinct !DILexicalBlock(scope: !249, file: !81, line: 85, column: 63)
!259 = !DILocation(line: 89, column: 30, scope: !216)
!260 = !DILocation(line: 89, column: 5, scope: !216)
!261 = !DILocation(line: 89, column: 8, scope: !216)
!262 = !DILocation(line: 89, column: 12, scope: !216)
!263 = !DILocation(line: 89, column: 19, scope: !216)
!264 = !DILocation(line: 89, column: 22, scope: !216)
!265 = !DILocation(line: 89, column: 17, scope: !216)
!266 = !DILocation(line: 89, column: 28, scope: !216)
!267 = !DILocation(line: 92, column: 29, scope: !216)
!268 = !DILocation(line: 92, column: 32, scope: !216)
!269 = !DILocation(line: 92, column: 39, scope: !216)
!270 = !DILocation(line: 92, column: 5, scope: !216)
!271 = !DILocation(line: 93, column: 26, scope: !216)
!272 = !DILocation(line: 93, column: 29, scope: !216)
!273 = !DILocation(line: 93, column: 36, scope: !216)
!274 = !DILocation(line: 93, column: 5, scope: !216)
!275 = !DILocation(line: 95, column: 5, scope: !216)
!276 = !DILocation(line: 96, column: 1, scope: !216)
!277 = distinct !DISubprogram(name: "verification_ignore", scope: !278, file: !278, line: 107, type: !279, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!278 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8acc7bed9ebbe74ee03a85269867f499")
!279 = !DISubroutineType(types: !280)
!280 = !{null}
!281 = !DILocation(line: 109, column: 5, scope: !277)
!282 = !DILocation(line: 110, column: 1, scope: !277)
!283 = distinct !DISubprogram(name: "xbo_reset", scope: !154, file: !154, line: 106, type: !284, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!284 = !DISubroutineType(types: !285)
!285 = !{null, !206}
!286 = !DILocalVariable(name: "xbo", arg: 1, scope: !283, file: !154, line: 106, type: !206)
!287 = !DILocation(line: 106, column: 18, scope: !283)
!288 = !DILocation(line: 111, column: 1, scope: !283)
!289 = distinct !DISubprogram(name: "reader", scope: !32, file: !32, line: 74, type: !143, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !145)
!290 = !DILocalVariable(name: "arg", arg: 1, scope: !289, file: !32, line: 74, type: !19)
!291 = !DILocation(line: 74, column: 14, scope: !289)
!292 = !DILocalVariable(name: "tid", scope: !289, file: !32, line: 76, type: !14)
!293 = !DILocation(line: 76, column: 16, scope: !289)
!294 = !DILocation(line: 76, column: 34, scope: !289)
!295 = !DILocation(line: 76, column: 22, scope: !289)
!296 = !DILocation(line: 77, column: 5, scope: !289)
!297 = !DILocation(line: 77, column: 5, scope: !298)
!298 = distinct !DILexicalBlock(scope: !289, file: !32, line: 77, column: 5)
!299 = !DILocation(line: 77, column: 5, scope: !300)
!300 = distinct !DILexicalBlock(scope: !298, file: !32, line: 77, column: 5)
!301 = !DILocation(line: 77, column: 5, scope: !302)
!302 = distinct !DILexicalBlock(scope: !300, file: !32, line: 77, column: 5)
!303 = !DILocalVariable(name: "xbo", scope: !289, file: !32, line: 79, type: !153)
!304 = !DILocation(line: 79, column: 11, scope: !289)
!305 = !DILocation(line: 80, column: 5, scope: !289)
!306 = !DILocation(line: 82, column: 5, scope: !289)
!307 = !DILocalVariable(name: "r", scope: !308, file: !32, line: 83, type: !19)
!308 = distinct !DILexicalBlock(scope: !289, file: !32, line: 82, column: 8)
!309 = !DILocation(line: 83, column: 15, scope: !308)
!310 = !DILocation(line: 84, column: 13, scope: !311)
!311 = distinct !DILexicalBlock(scope: !308, file: !32, line: 84, column: 13)
!312 = !DILocation(line: 84, column: 44, scope: !311)
!313 = !DILocation(line: 84, column: 13, scope: !308)
!314 = !DILocalVariable(name: "idx", scope: !315, file: !32, line: 85, type: !24)
!315 = distinct !DILexicalBlock(scope: !311, file: !32, line: 84, column: 65)
!316 = !DILocation(line: 85, column: 23, scope: !315)
!317 = !DILocation(line: 85, column: 29, scope: !315)
!318 = !DILocation(line: 86, column: 13, scope: !319)
!319 = distinct !DILexicalBlock(scope: !320, file: !32, line: 86, column: 13)
!320 = distinct !DILexicalBlock(scope: !315, file: !32, line: 86, column: 13)
!321 = !DILocation(line: 86, column: 13, scope: !320)
!322 = !DILocation(line: 87, column: 38, scope: !315)
!323 = !DILocation(line: 87, column: 26, scope: !315)
!324 = !DILocation(line: 87, column: 19, scope: !315)
!325 = !DILocation(line: 87, column: 13, scope: !315)
!326 = !DILocation(line: 87, column: 24, scope: !315)
!327 = !DILocation(line: 88, column: 13, scope: !328)
!328 = distinct !DILexicalBlock(scope: !329, file: !32, line: 88, column: 13)
!329 = distinct !DILexicalBlock(scope: !315, file: !32, line: 88, column: 13)
!330 = !DILocation(line: 88, column: 13, scope: !329)
!331 = !DILocation(line: 89, column: 9, scope: !315)
!332 = !DILocation(line: 91, column: 13, scope: !333)
!333 = distinct !DILexicalBlock(scope: !311, file: !32, line: 89, column: 16)
!334 = !DILocation(line: 93, column: 9, scope: !308)
!335 = !DILocation(line: 94, column: 5, scope: !308)
!336 = !DILocation(line: 94, column: 14, scope: !289)
!337 = !DILocation(line: 94, column: 42, scope: !289)
!338 = distinct !{!338, !306, !339, !195}
!339 = !DILocation(line: 94, column: 57, scope: !289)
!340 = !DILocation(line: 96, column: 5, scope: !289)
!341 = distinct !DISubprogram(name: "bounded_mpmc_deq", scope: !81, file: !81, line: 111, type: !342, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!342 = !DISubroutineType(types: !343)
!343 = !{!219, !220, !94}
!344 = !DILocalVariable(name: "q", arg: 1, scope: !341, file: !81, line: 111, type: !220)
!345 = !DILocation(line: 111, column: 34, scope: !341)
!346 = !DILocalVariable(name: "v", arg: 2, scope: !341, file: !81, line: 111, type: !94)
!347 = !DILocation(line: 111, column: 44, scope: !341)
!348 = !DILocalVariable(name: "curr", scope: !341, file: !81, line: 113, type: !24)
!349 = !DILocation(line: 113, column: 15, scope: !341)
!350 = !DILocalVariable(name: "next", scope: !341, file: !81, line: 113, type: !24)
!351 = !DILocation(line: 113, column: 21, scope: !341)
!352 = !DILocation(line: 116, column: 32, scope: !341)
!353 = !DILocation(line: 116, column: 35, scope: !341)
!354 = !DILocation(line: 116, column: 12, scope: !341)
!355 = !DILocation(line: 116, column: 10, scope: !341)
!356 = !DILocation(line: 117, column: 12, scope: !341)
!357 = !DILocation(line: 117, column: 17, scope: !341)
!358 = !DILocation(line: 117, column: 10, scope: !341)
!359 = !DILocation(line: 118, column: 9, scope: !360)
!360 = distinct !DILexicalBlock(scope: !341, file: !81, line: 118, column: 9)
!361 = !DILocation(line: 118, column: 37, scope: !360)
!362 = !DILocation(line: 118, column: 40, scope: !360)
!363 = !DILocation(line: 118, column: 17, scope: !360)
!364 = !DILocation(line: 118, column: 14, scope: !360)
!365 = !DILocation(line: 118, column: 9, scope: !341)
!366 = !DILocation(line: 119, column: 9, scope: !367)
!367 = distinct !DILexicalBlock(scope: !360, file: !81, line: 118, column: 48)
!368 = !DILocation(line: 121, column: 32, scope: !369)
!369 = distinct !DILexicalBlock(scope: !341, file: !81, line: 121, column: 9)
!370 = !DILocation(line: 121, column: 35, scope: !369)
!371 = !DILocation(line: 121, column: 42, scope: !369)
!372 = !DILocation(line: 121, column: 48, scope: !369)
!373 = !DILocation(line: 121, column: 9, scope: !369)
!374 = !DILocation(line: 121, column: 57, scope: !369)
!375 = !DILocation(line: 121, column: 54, scope: !369)
!376 = !DILocation(line: 121, column: 9, scope: !341)
!377 = !DILocation(line: 122, column: 9, scope: !378)
!378 = distinct !DILexicalBlock(scope: !369, file: !81, line: 121, column: 63)
!379 = !DILocation(line: 125, column: 10, scope: !341)
!380 = !DILocation(line: 125, column: 13, scope: !341)
!381 = !DILocation(line: 125, column: 17, scope: !341)
!382 = !DILocation(line: 125, column: 24, scope: !341)
!383 = !DILocation(line: 125, column: 27, scope: !341)
!384 = !DILocation(line: 125, column: 22, scope: !341)
!385 = !DILocation(line: 125, column: 6, scope: !341)
!386 = !DILocation(line: 125, column: 8, scope: !341)
!387 = !DILocation(line: 128, column: 29, scope: !341)
!388 = !DILocation(line: 128, column: 32, scope: !341)
!389 = !DILocation(line: 128, column: 39, scope: !341)
!390 = !DILocation(line: 128, column: 5, scope: !341)
!391 = !DILocation(line: 129, column: 26, scope: !341)
!392 = !DILocation(line: 129, column: 29, scope: !341)
!393 = !DILocation(line: 129, column: 36, scope: !341)
!394 = !DILocation(line: 129, column: 5, scope: !341)
!395 = !DILocation(line: 131, column: 5, scope: !341)
!396 = !DILocation(line: 132, column: 1, scope: !341)
!397 = distinct !DISubprogram(name: "vatomic32_get_inc_rlx", scope: !398, file: !398, line: 2517, type: !399, scopeLine: 2518, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!398 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!399 = !DISubroutineType(types: !400)
!400 = !{!24, !401}
!401 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64)
!402 = !DILocalVariable(name: "a", arg: 1, scope: !397, file: !398, line: 2517, type: !401)
!403 = !DILocation(line: 2517, column: 36, scope: !397)
!404 = !DILocation(line: 2519, column: 34, scope: !397)
!405 = !DILocation(line: 2519, column: 12, scope: !397)
!406 = !DILocation(line: 2519, column: 5, scope: !397)
!407 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !408, file: !408, line: 193, type: !409, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!408 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!409 = !DISubroutineType(types: !410)
!410 = !{!24, !411}
!411 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !412, size: 64)
!412 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !85)
!413 = !DILocalVariable(name: "a", arg: 1, scope: !407, file: !408, line: 193, type: !411)
!414 = !DILocation(line: 193, column: 39, scope: !407)
!415 = !DILocation(line: 195, column: 5, scope: !407)
!416 = !{i64 2148177023}
!417 = !DILocalVariable(name: "tmp", scope: !407, file: !408, line: 196, type: !24)
!418 = !DILocation(line: 196, column: 15, scope: !407)
!419 = !DILocation(line: 196, column: 49, scope: !407)
!420 = !DILocation(line: 196, column: 52, scope: !407)
!421 = !DILocation(line: 196, column: 32, scope: !407)
!422 = !DILocation(line: 197, column: 5, scope: !407)
!423 = !{i64 2148177063}
!424 = !DILocation(line: 198, column: 12, scope: !407)
!425 = !DILocation(line: 198, column: 5, scope: !407)
!426 = distinct !DISubprogram(name: "main", scope: !32, file: !32, line: 100, type: !138, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !145)
!427 = !DILocation(line: 102, column: 5, scope: !426)
!428 = !DILocalVariable(name: "t", scope: !426, file: !32, line: 104, type: !429)
!429 = !DICompositeType(tag: DW_TAG_array_type, baseType: !430, size: 256, elements: !76)
!430 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !431, line: 27, baseType: !18)
!431 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!432 = !DILocation(line: 104, column: 15, scope: !426)
!433 = !DILocalVariable(name: "i", scope: !434, file: !32, line: 106, type: !14)
!434 = distinct !DILexicalBlock(scope: !426, file: !32, line: 106, column: 5)
!435 = !DILocation(line: 106, column: 21, scope: !434)
!436 = !DILocation(line: 106, column: 10, scope: !434)
!437 = !DILocation(line: 106, column: 28, scope: !438)
!438 = distinct !DILexicalBlock(scope: !434, file: !32, line: 106, column: 5)
!439 = !DILocation(line: 106, column: 30, scope: !438)
!440 = !DILocation(line: 106, column: 5, scope: !434)
!441 = !DILocation(line: 107, column: 33, scope: !442)
!442 = distinct !DILexicalBlock(scope: !438, file: !32, line: 106, column: 47)
!443 = !DILocation(line: 107, column: 31, scope: !442)
!444 = !DILocation(line: 107, column: 56, scope: !442)
!445 = !DILocation(line: 107, column: 48, scope: !442)
!446 = !DILocation(line: 107, column: 15, scope: !442)
!447 = !DILocation(line: 108, column: 5, scope: !442)
!448 = !DILocation(line: 106, column: 43, scope: !438)
!449 = !DILocation(line: 106, column: 5, scope: !438)
!450 = distinct !{!450, !440, !451, !195}
!451 = !DILocation(line: 108, column: 5, scope: !434)
!452 = !DILocalVariable(name: "i", scope: !453, file: !32, line: 109, type: !14)
!453 = distinct !DILexicalBlock(scope: !426, file: !32, line: 109, column: 5)
!454 = !DILocation(line: 109, column: 21, scope: !453)
!455 = !DILocation(line: 109, column: 10, scope: !453)
!456 = !DILocation(line: 109, column: 28, scope: !457)
!457 = distinct !DILexicalBlock(scope: !453, file: !32, line: 109, column: 5)
!458 = !DILocation(line: 109, column: 30, scope: !457)
!459 = !DILocation(line: 109, column: 5, scope: !453)
!460 = !DILocation(line: 110, column: 44, scope: !461)
!461 = distinct !DILexicalBlock(scope: !457, file: !32, line: 109, column: 47)
!462 = !DILocation(line: 110, column: 42, scope: !461)
!463 = !DILocation(line: 110, column: 31, scope: !461)
!464 = !DILocation(line: 110, column: 67, scope: !461)
!465 = !DILocation(line: 110, column: 59, scope: !461)
!466 = !DILocation(line: 110, column: 15, scope: !461)
!467 = !DILocation(line: 111, column: 5, scope: !461)
!468 = !DILocation(line: 109, column: 43, scope: !457)
!469 = !DILocation(line: 109, column: 5, scope: !457)
!470 = distinct !{!470, !459, !471, !195}
!471 = !DILocation(line: 111, column: 5, scope: !453)
!472 = !DILocalVariable(name: "i", scope: !473, file: !32, line: 113, type: !14)
!473 = distinct !DILexicalBlock(scope: !426, file: !32, line: 113, column: 5)
!474 = !DILocation(line: 113, column: 21, scope: !473)
!475 = !DILocation(line: 113, column: 10, scope: !473)
!476 = !DILocation(line: 113, column: 28, scope: !477)
!477 = distinct !DILexicalBlock(scope: !473, file: !32, line: 113, column: 5)
!478 = !DILocation(line: 113, column: 30, scope: !477)
!479 = !DILocation(line: 113, column: 5, scope: !473)
!480 = !DILocation(line: 114, column: 30, scope: !481)
!481 = distinct !DILexicalBlock(scope: !477, file: !32, line: 113, column: 47)
!482 = !DILocation(line: 114, column: 28, scope: !481)
!483 = !DILocation(line: 114, column: 15, scope: !481)
!484 = !DILocation(line: 115, column: 5, scope: !481)
!485 = !DILocation(line: 113, column: 43, scope: !477)
!486 = !DILocation(line: 113, column: 5, scope: !477)
!487 = distinct !{!487, !479, !488, !195}
!488 = !DILocation(line: 115, column: 5, scope: !473)
!489 = !DILocalVariable(name: "found", scope: !426, file: !32, line: 118, type: !140)
!490 = !DILocation(line: 118, column: 9, scope: !426)
!491 = !DILocalVariable(name: "i", scope: !492, file: !32, line: 119, type: !140)
!492 = distinct !DILexicalBlock(scope: !426, file: !32, line: 119, column: 5)
!493 = !DILocation(line: 119, column: 14, scope: !492)
!494 = !DILocation(line: 119, column: 10, scope: !492)
!495 = !DILocation(line: 119, column: 21, scope: !496)
!496 = distinct !DILexicalBlock(scope: !492, file: !32, line: 119, column: 5)
!497 = !DILocation(line: 119, column: 23, scope: !496)
!498 = !DILocation(line: 119, column: 5, scope: !492)
!499 = !DILocalVariable(name: "j", scope: !500, file: !32, line: 120, type: !140)
!500 = distinct !DILexicalBlock(scope: !501, file: !32, line: 120, column: 9)
!501 = distinct !DILexicalBlock(scope: !496, file: !32, line: 119, column: 44)
!502 = !DILocation(line: 120, column: 18, scope: !500)
!503 = !DILocation(line: 120, column: 14, scope: !500)
!504 = !DILocation(line: 120, column: 25, scope: !505)
!505 = distinct !DILexicalBlock(scope: !500, file: !32, line: 120, column: 9)
!506 = !DILocation(line: 120, column: 27, scope: !505)
!507 = !DILocation(line: 120, column: 9, scope: !500)
!508 = !DILocation(line: 121, column: 23, scope: !509)
!509 = distinct !DILexicalBlock(scope: !510, file: !32, line: 121, column: 17)
!510 = distinct !DILexicalBlock(scope: !505, file: !32, line: 120, column: 48)
!511 = !DILocation(line: 121, column: 17, scope: !509)
!512 = !DILocation(line: 121, column: 35, scope: !509)
!513 = !DILocation(line: 121, column: 29, scope: !509)
!514 = !DILocation(line: 121, column: 26, scope: !509)
!515 = !DILocation(line: 121, column: 17, scope: !510)
!516 = !DILocation(line: 122, column: 23, scope: !517)
!517 = distinct !DILexicalBlock(scope: !509, file: !32, line: 121, column: 39)
!518 = !DILocation(line: 122, column: 17, scope: !517)
!519 = !DILocation(line: 122, column: 26, scope: !517)
!520 = !DILocation(line: 123, column: 22, scope: !517)
!521 = !DILocation(line: 124, column: 17, scope: !517)
!522 = !DILocation(line: 126, column: 9, scope: !510)
!523 = !DILocation(line: 120, column: 44, scope: !505)
!524 = !DILocation(line: 120, column: 9, scope: !505)
!525 = distinct !{!525, !507, !526, !195}
!526 = !DILocation(line: 126, column: 9, scope: !500)
!527 = !DILocation(line: 127, column: 5, scope: !501)
!528 = !DILocation(line: 119, column: 40, scope: !496)
!529 = !DILocation(line: 119, column: 5, scope: !496)
!530 = distinct !{!530, !498, !531, !195}
!531 = !DILocation(line: 127, column: 5, scope: !492)
!532 = !DILocation(line: 128, column: 5, scope: !533)
!533 = distinct !DILexicalBlock(scope: !534, file: !32, line: 128, column: 5)
!534 = distinct !DILexicalBlock(scope: !426, file: !32, line: 128, column: 5)
!535 = !DILocation(line: 128, column: 5, scope: !534)
!536 = !DILocalVariable(name: "x", scope: !426, file: !32, line: 129, type: !24)
!537 = !DILocation(line: 129, column: 15, scope: !426)
!538 = !DILocation(line: 129, column: 19, scope: !426)
!539 = !DILocation(line: 130, column: 5, scope: !540)
!540 = distinct !DILexicalBlock(scope: !541, file: !32, line: 130, column: 5)
!541 = distinct !DILexicalBlock(scope: !426, file: !32, line: 130, column: 5)
!542 = !DILocation(line: 130, column: 5, scope: !541)
!543 = !DILocalVariable(name: "r", scope: !426, file: !32, line: 132, type: !19)
!544 = !DILocation(line: 132, column: 11, scope: !426)
!545 = !DILocalVariable(name: "ret", scope: !426, file: !32, line: 133, type: !219)
!546 = !DILocation(line: 133, column: 19, scope: !426)
!547 = !DILocation(line: 133, column: 25, scope: !426)
!548 = !DILocation(line: 134, column: 5, scope: !549)
!549 = distinct !DILexicalBlock(scope: !550, file: !32, line: 134, column: 5)
!550 = distinct !DILexicalBlock(scope: !426, file: !32, line: 134, column: 5)
!551 = !DILocation(line: 134, column: 5, scope: !550)
!552 = !DILocation(line: 136, column: 5, scope: !426)
!553 = !DILocation(line: 136, column: 5, scope: !554)
!554 = distinct !DILexicalBlock(scope: !426, file: !32, line: 136, column: 5)
!555 = !DILocation(line: 136, column: 5, scope: !556)
!556 = distinct !DILexicalBlock(scope: !554, file: !32, line: 136, column: 5)
!557 = !DILocation(line: 136, column: 5, scope: !558)
!558 = distinct !DILexicalBlock(scope: !556, file: !32, line: 136, column: 5)
!559 = !DILocation(line: 136, column: 5, scope: !560)
!560 = distinct !DILexicalBlock(scope: !558, file: !32, line: 136, column: 5)
!561 = !DILocation(line: 136, column: 5, scope: !562)
!562 = distinct !DILexicalBlock(scope: !560, file: !32, line: 136, column: 5)
!563 = !DILocation(line: 138, column: 5, scope: !426)
!564 = distinct !DISubprogram(name: "bounded_mpmc_init", scope: !81, file: !81, line: 50, type: !565, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!565 = !DISubroutineType(types: !566)
!566 = !{null, !220, !94, !24}
!567 = !DILocalVariable(name: "q", arg: 1, scope: !564, file: !81, line: 50, type: !220)
!568 = !DILocation(line: 50, column: 35, scope: !564)
!569 = !DILocalVariable(name: "b", arg: 2, scope: !564, file: !81, line: 50, type: !94)
!570 = !DILocation(line: 50, column: 45, scope: !564)
!571 = !DILocalVariable(name: "s", arg: 3, scope: !564, file: !81, line: 50, type: !24)
!572 = !DILocation(line: 50, column: 58, scope: !564)
!573 = !DILocation(line: 52, column: 5, scope: !574)
!574 = distinct !DILexicalBlock(scope: !575, file: !81, line: 52, column: 5)
!575 = distinct !DILexicalBlock(scope: !564, file: !81, line: 52, column: 5)
!576 = !DILocation(line: 52, column: 5, scope: !575)
!577 = !DILocation(line: 53, column: 5, scope: !578)
!578 = distinct !DILexicalBlock(scope: !579, file: !81, line: 53, column: 5)
!579 = distinct !DILexicalBlock(scope: !564, file: !81, line: 53, column: 5)
!580 = !DILocation(line: 53, column: 5, scope: !579)
!581 = !DILocation(line: 55, column: 15, scope: !564)
!582 = !DILocation(line: 55, column: 5, scope: !564)
!583 = !DILocation(line: 55, column: 8, scope: !564)
!584 = !DILocation(line: 55, column: 13, scope: !564)
!585 = !DILocation(line: 56, column: 15, scope: !564)
!586 = !DILocation(line: 56, column: 5, scope: !564)
!587 = !DILocation(line: 56, column: 8, scope: !564)
!588 = !DILocation(line: 56, column: 13, scope: !564)
!589 = !DILocation(line: 57, column: 21, scope: !564)
!590 = !DILocation(line: 57, column: 24, scope: !564)
!591 = !DILocation(line: 57, column: 5, scope: !564)
!592 = !DILocation(line: 58, column: 21, scope: !564)
!593 = !DILocation(line: 58, column: 24, scope: !564)
!594 = !DILocation(line: 58, column: 5, scope: !564)
!595 = !DILocation(line: 59, column: 21, scope: !564)
!596 = !DILocation(line: 59, column: 24, scope: !564)
!597 = !DILocation(line: 59, column: 5, scope: !564)
!598 = !DILocation(line: 60, column: 21, scope: !564)
!599 = !DILocation(line: 60, column: 24, scope: !564)
!600 = !DILocation(line: 60, column: 5, scope: !564)
!601 = !DILocation(line: 61, column: 1, scope: !564)
!602 = distinct !DISubprogram(name: "vatomic32_read", scope: !408, file: !408, line: 165, type: !409, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!603 = !DILocalVariable(name: "a", arg: 1, scope: !602, file: !408, line: 165, type: !411)
!604 = !DILocation(line: 165, column: 35, scope: !602)
!605 = !DILocation(line: 167, column: 5, scope: !602)
!606 = !{i64 2148176867}
!607 = !DILocalVariable(name: "tmp", scope: !602, file: !408, line: 168, type: !24)
!608 = !DILocation(line: 168, column: 15, scope: !602)
!609 = !DILocation(line: 168, column: 49, scope: !602)
!610 = !DILocation(line: 168, column: 52, scope: !602)
!611 = !DILocation(line: 168, column: 32, scope: !602)
!612 = !DILocation(line: 169, column: 5, scope: !602)
!613 = !{i64 2148176907}
!614 = !DILocation(line: 170, column: 12, scope: !602)
!615 = !DILocation(line: 170, column: 5, scope: !602)
!616 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !408, file: !408, line: 179, type: !409, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!617 = !DILocalVariable(name: "a", arg: 1, scope: !616, file: !408, line: 179, type: !411)
!618 = !DILocation(line: 179, column: 39, scope: !616)
!619 = !DILocation(line: 181, column: 5, scope: !616)
!620 = !{i64 2148176945}
!621 = !DILocalVariable(name: "tmp", scope: !616, file: !408, line: 182, type: !24)
!622 = !DILocation(line: 182, column: 15, scope: !616)
!623 = !DILocation(line: 182, column: 49, scope: !616)
!624 = !DILocation(line: 182, column: 52, scope: !616)
!625 = !DILocation(line: 182, column: 32, scope: !616)
!626 = !DILocation(line: 183, column: 5, scope: !616)
!627 = !{i64 2148176985}
!628 = !DILocation(line: 184, column: 12, scope: !616)
!629 = !DILocation(line: 184, column: 5, scope: !616)
!630 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rel", scope: !408, file: !408, line: 1099, type: !631, scopeLine: 1100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!631 = !DISubroutineType(types: !632)
!632 = !{!24, !401, !24, !24}
!633 = !DILocalVariable(name: "a", arg: 1, scope: !630, file: !408, line: 1099, type: !401)
!634 = !DILocation(line: 1099, column: 36, scope: !630)
!635 = !DILocalVariable(name: "e", arg: 2, scope: !630, file: !408, line: 1099, type: !24)
!636 = !DILocation(line: 1099, column: 49, scope: !630)
!637 = !DILocalVariable(name: "v", arg: 3, scope: !630, file: !408, line: 1099, type: !24)
!638 = !DILocation(line: 1099, column: 62, scope: !630)
!639 = !DILocalVariable(name: "exp", scope: !630, file: !408, line: 1101, type: !24)
!640 = !DILocation(line: 1101, column: 15, scope: !630)
!641 = !DILocation(line: 1101, column: 32, scope: !630)
!642 = !DILocation(line: 1102, column: 5, scope: !630)
!643 = !{i64 2148181879}
!644 = !DILocation(line: 1103, column: 34, scope: !630)
!645 = !DILocation(line: 1103, column: 37, scope: !630)
!646 = !DILocation(line: 1103, column: 58, scope: !630)
!647 = !DILocation(line: 1103, column: 5, scope: !630)
!648 = !DILocation(line: 1105, column: 5, scope: !630)
!649 = !{i64 2148181921}
!650 = !DILocation(line: 1106, column: 12, scope: !630)
!651 = !DILocation(line: 1106, column: 5, scope: !630)
!652 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !398, file: !398, line: 4390, type: !653, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!653 = !DISubroutineType(types: !654)
!654 = !{!24, !411, !24}
!655 = !DILocalVariable(name: "a", arg: 1, scope: !652, file: !398, line: 4390, type: !411)
!656 = !DILocation(line: 4390, column: 43, scope: !652)
!657 = !DILocalVariable(name: "c", arg: 2, scope: !652, file: !398, line: 4390, type: !24)
!658 = !DILocation(line: 4390, column: 56, scope: !652)
!659 = !DILocalVariable(name: "ret", scope: !652, file: !398, line: 4392, type: !24)
!660 = !DILocation(line: 4392, column: 15, scope: !652)
!661 = !DILocation(line: 4392, column: 21, scope: !652)
!662 = !DILocalVariable(name: "o", scope: !652, file: !398, line: 4393, type: !24)
!663 = !DILocation(line: 4393, column: 15, scope: !652)
!664 = !DILocalVariable(name: "tmp", scope: !665, file: !398, line: 4394, type: !140)
!665 = distinct !DILexicalBlock(scope: !652, file: !398, line: 4394, column: 5)
!666 = !DILocation(line: 4394, column: 5, scope: !665)
!667 = !DILocation(line: 4394, column: 5, scope: !668)
!668 = distinct !DILexicalBlock(scope: !665, file: !398, line: 4394, column: 5)
!669 = !DILocation(line: 4395, column: 9, scope: !670)
!670 = distinct !DILexicalBlock(scope: !668, file: !398, line: 4394, column: 52)
!671 = !DILocation(line: 4395, column: 9, scope: !672)
!672 = distinct !DILexicalBlock(scope: !670, file: !398, line: 4395, column: 9)
!673 = !DILocation(line: 4396, column: 15, scope: !670)
!674 = !DILocation(line: 4396, column: 13, scope: !670)
!675 = distinct !{!675, !666, !676, !195}
!676 = !DILocation(line: 4397, column: 5, scope: !665)
!677 = !DILocation(line: 4398, column: 12, scope: !652)
!678 = !DILocation(line: 4398, column: 5, scope: !652)
!679 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !408, file: !408, line: 428, type: !680, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!680 = !DISubroutineType(types: !681)
!681 = !{null, !401, !24}
!682 = !DILocalVariable(name: "a", arg: 1, scope: !679, file: !408, line: 428, type: !401)
!683 = !DILocation(line: 428, column: 34, scope: !679)
!684 = !DILocalVariable(name: "v", arg: 2, scope: !679, file: !408, line: 428, type: !24)
!685 = !DILocation(line: 428, column: 47, scope: !679)
!686 = !DILocation(line: 430, column: 5, scope: !679)
!687 = !{i64 2148178349}
!688 = !DILocation(line: 431, column: 23, scope: !679)
!689 = !DILocation(line: 431, column: 26, scope: !679)
!690 = !DILocation(line: 431, column: 30, scope: !679)
!691 = !DILocation(line: 431, column: 5, scope: !679)
!692 = !DILocation(line: 432, column: 5, scope: !679)
!693 = !{i64 2148178389}
!694 = !DILocation(line: 433, column: 1, scope: !679)
!695 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !398, file: !398, line: 4407, type: !653, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!696 = !DILocalVariable(name: "a", arg: 1, scope: !695, file: !398, line: 4407, type: !411)
!697 = !DILocation(line: 4407, column: 43, scope: !695)
!698 = !DILocalVariable(name: "c", arg: 2, scope: !695, file: !398, line: 4407, type: !24)
!699 = !DILocation(line: 4407, column: 56, scope: !695)
!700 = !DILocalVariable(name: "ret", scope: !695, file: !398, line: 4409, type: !24)
!701 = !DILocation(line: 4409, column: 15, scope: !695)
!702 = !DILocation(line: 4409, column: 21, scope: !695)
!703 = !DILocalVariable(name: "o", scope: !695, file: !398, line: 4410, type: !24)
!704 = !DILocation(line: 4410, column: 15, scope: !695)
!705 = !DILocalVariable(name: "tmp", scope: !706, file: !398, line: 4411, type: !140)
!706 = distinct !DILexicalBlock(scope: !695, file: !398, line: 4411, column: 5)
!707 = !DILocation(line: 4411, column: 5, scope: !706)
!708 = !DILocation(line: 4411, column: 5, scope: !709)
!709 = distinct !DILexicalBlock(scope: !706, file: !398, line: 4411, column: 5)
!710 = !DILocation(line: 4412, column: 9, scope: !711)
!711 = distinct !DILexicalBlock(scope: !709, file: !398, line: 4411, column: 52)
!712 = !DILocation(line: 4412, column: 9, scope: !713)
!713 = distinct !DILexicalBlock(scope: !711, file: !398, line: 4412, column: 9)
!714 = !DILocation(line: 4413, column: 15, scope: !711)
!715 = !DILocation(line: 4413, column: 13, scope: !711)
!716 = distinct !{!716, !707, !717, !195}
!717 = !DILocation(line: 4414, column: 5, scope: !706)
!718 = !DILocation(line: 4415, column: 12, scope: !695)
!719 = !DILocation(line: 4415, column: 5, scope: !695)
!720 = distinct !DISubprogram(name: "vatomic32_get_add_rlx", scope: !408, file: !408, line: 2393, type: !721, scopeLine: 2394, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!721 = !DISubroutineType(types: !722)
!722 = !{!24, !401, !24}
!723 = !DILocalVariable(name: "a", arg: 1, scope: !720, file: !408, line: 2393, type: !401)
!724 = !DILocation(line: 2393, column: 36, scope: !720)
!725 = !DILocalVariable(name: "v", arg: 2, scope: !720, file: !408, line: 2393, type: !24)
!726 = !DILocation(line: 2393, column: 49, scope: !720)
!727 = !DILocation(line: 2395, column: 5, scope: !720)
!728 = !{i64 2148188537}
!729 = !DILocalVariable(name: "tmp", scope: !720, file: !408, line: 2396, type: !24)
!730 = !DILocation(line: 2396, column: 15, scope: !720)
!731 = !DILocation(line: 2396, column: 52, scope: !720)
!732 = !DILocation(line: 2396, column: 55, scope: !720)
!733 = !DILocation(line: 2396, column: 59, scope: !720)
!734 = !DILocation(line: 2396, column: 32, scope: !720)
!735 = !DILocation(line: 2397, column: 5, scope: !720)
!736 = !{i64 2148188577}
!737 = !DILocation(line: 2398, column: 12, scope: !720)
!738 = !DILocation(line: 2398, column: 5, scope: !720)
!739 = distinct !DISubprogram(name: "vatomic32_init", scope: !398, file: !398, line: 4190, type: !680, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!740 = !DILocalVariable(name: "a", arg: 1, scope: !739, file: !398, line: 4190, type: !401)
!741 = !DILocation(line: 4190, column: 29, scope: !739)
!742 = !DILocalVariable(name: "v", arg: 2, scope: !739, file: !398, line: 4190, type: !24)
!743 = !DILocation(line: 4190, column: 42, scope: !739)
!744 = !DILocation(line: 4192, column: 21, scope: !739)
!745 = !DILocation(line: 4192, column: 24, scope: !739)
!746 = !DILocation(line: 4192, column: 5, scope: !739)
!747 = !DILocation(line: 4193, column: 1, scope: !739)
!748 = distinct !DISubprogram(name: "vatomic32_write", scope: !408, file: !408, line: 415, type: !680, scopeLine: 416, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!749 = !DILocalVariable(name: "a", arg: 1, scope: !748, file: !408, line: 415, type: !401)
!750 = !DILocation(line: 415, column: 30, scope: !748)
!751 = !DILocalVariable(name: "v", arg: 2, scope: !748, file: !408, line: 415, type: !24)
!752 = !DILocation(line: 415, column: 43, scope: !748)
!753 = !DILocation(line: 417, column: 5, scope: !748)
!754 = !{i64 2148178271}
!755 = !DILocation(line: 418, column: 23, scope: !748)
!756 = !DILocation(line: 418, column: 26, scope: !748)
!757 = !DILocation(line: 418, column: 30, scope: !748)
!758 = !DILocation(line: 418, column: 5, scope: !748)
!759 = !DILocation(line: 419, column: 5, scope: !748)
!760 = !{i64 2148178311}
!761 = !DILocation(line: 420, column: 1, scope: !748)
