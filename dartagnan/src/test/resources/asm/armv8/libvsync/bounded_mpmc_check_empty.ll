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
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 87, ptr noundef @__PRETTY_FUNCTION__.reader) #4, !dbg !318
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
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 89, ptr noundef @__PRETTY_FUNCTION__.reader) #4, !dbg !327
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
    #dbg_declare(ptr %2, !409, !DIExpression(), !410)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !411, !srcloc !412
    #dbg_declare(ptr %3, !413, !DIExpression(), !414)
  %5 = load ptr, ptr %2, align 8, !dbg !415
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !416
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !417
  store i32 %7, ptr %4, align 4, !dbg !417
  %8 = load i32, ptr %4, align 4, !dbg !417
  store i32 %8, ptr %3, align 4, !dbg !414
  call void asm sideeffect "", "~{memory}"() #5, !dbg !418, !srcloc !419
  %9 = load i32, ptr %3, align 4, !dbg !420
  ret i32 %9, !dbg !421
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !422 {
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
  call void @bounded_mpmc_init(ptr noundef @g_queue, ptr noundef @g_buf, i32 noundef 4), !dbg !423
    #dbg_declare(ptr %2, !424, !DIExpression(), !428)
    #dbg_declare(ptr %3, !429, !DIExpression(), !431)
  store i64 0, ptr %3, align 8, !dbg !431
  br label %12, !dbg !432

12:                                               ; preds = %21, %0
  %13 = load i64, ptr %3, align 8, !dbg !433
  %14 = icmp ult i64 %13, 2, !dbg !435
  br i1 %14, label %15, label %24, !dbg !436

15:                                               ; preds = %12
  %16 = load i64, ptr %3, align 8, !dbg !437
  %17 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %16, !dbg !439
  %18 = load i64, ptr %3, align 8, !dbg !440
  %19 = inttoptr i64 %18 to ptr, !dbg !441
  %20 = call i32 @pthread_create(ptr noundef %17, ptr noundef null, ptr noundef @writer, ptr noundef %19) #5, !dbg !442
  br label %21, !dbg !443

21:                                               ; preds = %15
  %22 = load i64, ptr %3, align 8, !dbg !444
  %23 = add i64 %22, 1, !dbg !444
  store i64 %23, ptr %3, align 8, !dbg !444
  br label %12, !dbg !445, !llvm.loop !446

24:                                               ; preds = %12
    #dbg_declare(ptr %4, !448, !DIExpression(), !450)
  store i64 0, ptr %4, align 8, !dbg !450
  br label %25, !dbg !451

25:                                               ; preds = %35, %24
  %26 = load i64, ptr %4, align 8, !dbg !452
  %27 = icmp ult i64 %26, 2, !dbg !454
  br i1 %27, label %28, label %38, !dbg !455

28:                                               ; preds = %25
  %29 = load i64, ptr %4, align 8, !dbg !456
  %30 = add i64 2, %29, !dbg !458
  %31 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %30, !dbg !459
  %32 = load i64, ptr %4, align 8, !dbg !460
  %33 = inttoptr i64 %32 to ptr, !dbg !461
  %34 = call i32 @pthread_create(ptr noundef %31, ptr noundef null, ptr noundef @reader, ptr noundef %33) #5, !dbg !462
  br label %35, !dbg !463

35:                                               ; preds = %28
  %36 = load i64, ptr %4, align 8, !dbg !464
  %37 = add i64 %36, 1, !dbg !464
  store i64 %37, ptr %4, align 8, !dbg !464
  br label %25, !dbg !465, !llvm.loop !466

38:                                               ; preds = %25
    #dbg_declare(ptr %5, !468, !DIExpression(), !470)
  store i64 0, ptr %5, align 8, !dbg !470
  br label %39, !dbg !471

39:                                               ; preds = %47, %38
  %40 = load i64, ptr %5, align 8, !dbg !472
  %41 = icmp ult i64 %40, 4, !dbg !474
  br i1 %41, label %42, label %50, !dbg !475

42:                                               ; preds = %39
  %43 = load i64, ptr %5, align 8, !dbg !476
  %44 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %43, !dbg !478
  %45 = load i64, ptr %44, align 8, !dbg !478
  %46 = call i32 @pthread_join(i64 noundef %45, ptr noundef null), !dbg !479
  br label %47, !dbg !480

47:                                               ; preds = %42
  %48 = load i64, ptr %5, align 8, !dbg !481
  %49 = add i64 %48, 1, !dbg !481
  store i64 %49, ptr %5, align 8, !dbg !481
  br label %39, !dbg !482, !llvm.loop !483

50:                                               ; preds = %39
    #dbg_declare(ptr %6, !485, !DIExpression(), !486)
  store i32 0, ptr %6, align 4, !dbg !486
    #dbg_declare(ptr %7, !487, !DIExpression(), !489)
  store i32 0, ptr %7, align 4, !dbg !489
  br label %51, !dbg !490

51:                                               ; preds = %79, %50
  %52 = load i32, ptr %7, align 4, !dbg !491
  %53 = icmp slt i32 %52, 4, !dbg !493
  br i1 %53, label %54, label %82, !dbg !494

54:                                               ; preds = %51
    #dbg_declare(ptr %8, !495, !DIExpression(), !498)
  store i32 0, ptr %8, align 4, !dbg !498
  br label %55, !dbg !499

55:                                               ; preds = %75, %54
  %56 = load i32, ptr %8, align 4, !dbg !500
  %57 = icmp slt i32 %56, 4, !dbg !502
  br i1 %57, label %58, label %78, !dbg !503

58:                                               ; preds = %55
  %59 = load i32, ptr %7, align 4, !dbg !504
  %60 = sext i32 %59 to i64, !dbg !507
  %61 = getelementptr inbounds [4 x i64], ptr @g_val, i64 0, i64 %60, !dbg !507
  %62 = load i64, ptr %61, align 8, !dbg !507
  %63 = load i32, ptr %8, align 4, !dbg !508
  %64 = sext i32 %63 to i64, !dbg !509
  %65 = getelementptr inbounds [4 x i64], ptr @g_ret, i64 0, i64 %64, !dbg !509
  %66 = load i64, ptr %65, align 8, !dbg !509
  %67 = icmp eq i64 %62, %66, !dbg !510
  br i1 %67, label %68, label %74, !dbg !511

68:                                               ; preds = %58
  %69 = load i32, ptr %7, align 4, !dbg !512
  %70 = sext i32 %69 to i64, !dbg !514
  %71 = getelementptr inbounds [4 x i64], ptr @g_val, i64 0, i64 %70, !dbg !514
  store i64 16777215, ptr %71, align 8, !dbg !515
  %72 = load i32, ptr %6, align 4, !dbg !516
  %73 = add nsw i32 %72, 1, !dbg !516
  store i32 %73, ptr %6, align 4, !dbg !516
  br label %78, !dbg !517

74:                                               ; preds = %58
  br label %75, !dbg !518

75:                                               ; preds = %74
  %76 = load i32, ptr %8, align 4, !dbg !519
  %77 = add nsw i32 %76, 1, !dbg !519
  store i32 %77, ptr %8, align 4, !dbg !519
  br label %55, !dbg !520, !llvm.loop !521

78:                                               ; preds = %68, %55
  br label %79, !dbg !523

79:                                               ; preds = %78
  %80 = load i32, ptr %7, align 4, !dbg !524
  %81 = add nsw i32 %80, 1, !dbg !524
  store i32 %81, ptr %7, align 4, !dbg !524
  br label %51, !dbg !525, !llvm.loop !526

82:                                               ; preds = %51
  %83 = load i32, ptr %6, align 4, !dbg !528
  %84 = icmp eq i32 %83, 4, !dbg !528
  br i1 %84, label %85, label %86, !dbg !531

85:                                               ; preds = %82
  br label %87, !dbg !531

86:                                               ; preds = %82
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 129, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !528
  unreachable, !dbg !528

87:                                               ; preds = %85
    #dbg_declare(ptr %9, !532, !DIExpression(), !533)
  %88 = call i32 @vatomic32_read(ptr noundef @g_cs_x), !dbg !534
  store i32 %88, ptr %9, align 4, !dbg !533
  %89 = load i32, ptr %9, align 4, !dbg !535
  %90 = icmp eq i32 %89, 4, !dbg !535
  br i1 %90, label %91, label %92, !dbg !538

91:                                               ; preds = %87
  br label %93, !dbg !538

92:                                               ; preds = %87
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 131, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !535
  unreachable, !dbg !535

93:                                               ; preds = %91
    #dbg_declare(ptr %10, !539, !DIExpression(), !540)
  store ptr null, ptr %10, align 8, !dbg !540
    #dbg_declare(ptr %11, !541, !DIExpression(), !542)
  %94 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %10), !dbg !543
  store i32 %94, ptr %11, align 4, !dbg !542
  %95 = load i32, ptr %11, align 4, !dbg !544
  %96 = icmp eq i32 %95, 2, !dbg !544
  br i1 %96, label %97, label %98, !dbg !547

97:                                               ; preds = %93
  br label %99, !dbg !547

98:                                               ; preds = %93
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.1, i32 noundef 135, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !544
  unreachable, !dbg !544

99:                                               ; preds = %97
  br label %100, !dbg !548

100:                                              ; preds = %99
  br label %101, !dbg !549

101:                                              ; preds = %100
  %102 = load ptr, ptr %10, align 8, !dbg !551
  br label %103, !dbg !551

103:                                              ; preds = %101
  %104 = load i32, ptr %11, align 4, !dbg !553
  br label %105, !dbg !553

105:                                              ; preds = %103
  %106 = load i32, ptr %9, align 4, !dbg !555
  br label %107, !dbg !555

107:                                              ; preds = %105
  br label %108, !dbg !557

108:                                              ; preds = %107
  br label %109, !dbg !555

109:                                              ; preds = %108
  br label %110, !dbg !553

110:                                              ; preds = %109
  br label %111, !dbg !551

111:                                              ; preds = %110
  br label %112, !dbg !549

112:                                              ; preds = %111
  ret i32 0, !dbg !559
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @bounded_mpmc_init(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !560 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !563, !DIExpression(), !564)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !565, !DIExpression(), !566)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !567, !DIExpression(), !568)
  %7 = load ptr, ptr %5, align 8, !dbg !569
  %8 = icmp ne ptr %7, null, !dbg !569
  br i1 %8, label %9, label %11, !dbg !569

9:                                                ; preds = %3
  br i1 true, label %10, label %11, !dbg !572

10:                                               ; preds = %9
  br label %12, !dbg !572

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.7, ptr noundef @.str.8, i32 noundef 52, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #4, !dbg !569
  unreachable, !dbg !569

12:                                               ; preds = %10
  %13 = load i32, ptr %6, align 4, !dbg !573
  %14 = icmp ne i32 %13, 0, !dbg !573
  br i1 %14, label %15, label %17, !dbg !573

15:                                               ; preds = %12
  br i1 true, label %16, label %17, !dbg !576

16:                                               ; preds = %15
  br label %18, !dbg !576

17:                                               ; preds = %15, %12
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.8, i32 noundef 53, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #4, !dbg !573
  unreachable, !dbg !573

18:                                               ; preds = %16
  %19 = load ptr, ptr %5, align 8, !dbg !577
  %20 = load ptr, ptr %4, align 8, !dbg !578
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 4, !dbg !579
  store ptr %19, ptr %21, align 8, !dbg !580
  %22 = load i32, ptr %6, align 4, !dbg !581
  %23 = load ptr, ptr %4, align 8, !dbg !582
  %24 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %23, i32 0, i32 5, !dbg !583
  store i32 %22, ptr %24, align 8, !dbg !584
  %25 = load ptr, ptr %4, align 8, !dbg !585
  %26 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %25, i32 0, i32 2, !dbg !586
  call void @vatomic32_init(ptr noundef %26, i32 noundef 0), !dbg !587
  %27 = load ptr, ptr %4, align 8, !dbg !588
  %28 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %27, i32 0, i32 3, !dbg !589
  call void @vatomic32_init(ptr noundef %28, i32 noundef 0), !dbg !590
  %29 = load ptr, ptr %4, align 8, !dbg !591
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 0, !dbg !592
  call void @vatomic32_init(ptr noundef %30, i32 noundef 0), !dbg !593
  %31 = load ptr, ptr %4, align 8, !dbg !594
  %32 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %31, i32 0, i32 1, !dbg !595
  call void @vatomic32_init(ptr noundef %32, i32 noundef 0), !dbg !596
  ret void, !dbg !597
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read(ptr noundef %0) #0 !dbg !598 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !599, !DIExpression(), !600)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !601, !srcloc !602
    #dbg_declare(ptr %3, !603, !DIExpression(), !604)
  %5 = load ptr, ptr %2, align 8, !dbg !605
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !606
  %7 = load atomic i32, ptr %6 seq_cst, align 4, !dbg !607
  store i32 %7, ptr %4, align 4, !dbg !607
  %8 = load i32, ptr %4, align 4, !dbg !607
  store i32 %8, ptr %3, align 4, !dbg !604
  call void asm sideeffect "", "~{memory}"() #5, !dbg !608, !srcloc !609
  %9 = load i32, ptr %3, align 4, !dbg !610
  ret i32 %9, !dbg !611
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !612 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !613, !DIExpression(), !614)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !615, !srcloc !616
    #dbg_declare(ptr %3, !617, !DIExpression(), !618)
  %5 = load ptr, ptr %2, align 8, !dbg !619
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !620
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !621
  store i32 %7, ptr %4, align 4, !dbg !621
  %8 = load i32, ptr %4, align 4, !dbg !621
  store i32 %8, ptr %3, align 4, !dbg !618
  call void asm sideeffect "", "~{memory}"() #5, !dbg !622, !srcloc !623
  %9 = load i32, ptr %3, align 4, !dbg !624
  ret i32 %9, !dbg !625
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_rel(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !626 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !629, !DIExpression(), !630)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !631, !DIExpression(), !632)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !633, !DIExpression(), !634)
    #dbg_declare(ptr %7, !635, !DIExpression(), !636)
  %10 = load i32, ptr %5, align 4, !dbg !637
  store i32 %10, ptr %7, align 4, !dbg !636
  call void asm sideeffect "", "~{memory}"() #5, !dbg !638, !srcloc !639
  %11 = load ptr, ptr %4, align 8, !dbg !640
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !641
  %13 = load i32, ptr %6, align 4, !dbg !642
  store i32 %13, ptr %8, align 4, !dbg !643
  %14 = load i32, ptr %7, align 4, !dbg !643
  %15 = load i32, ptr %8, align 4, !dbg !643
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 release monotonic, align 4, !dbg !643
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !643
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !643
  br i1 %18, label %20, label %19, !dbg !643

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !643
  br label %20, !dbg !643

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !643
  store i8 %21, ptr %9, align 1, !dbg !643
  %22 = load i8, ptr %9, align 1, !dbg !643
  %23 = trunc i8 %22 to i1, !dbg !643
  call void asm sideeffect "", "~{memory}"() #5, !dbg !644, !srcloc !645
  %24 = load i32, ptr %7, align 4, !dbg !646
  ret i32 %24, !dbg !647
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !648 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !651, !DIExpression(), !652)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !653, !DIExpression(), !654)
    #dbg_declare(ptr %5, !655, !DIExpression(), !656)
  %7 = load i32, ptr %4, align 4, !dbg !657
  store i32 %7, ptr %5, align 4, !dbg !656
    #dbg_declare(ptr %6, !658, !DIExpression(), !659)
  store i32 0, ptr %6, align 4, !dbg !659
  call void @verification_loop_begin(), !dbg !660
  br label %8, !dbg !660

8:                                                ; preds = %22, %2
  call void @verification_spin_start(), !dbg !662
  %9 = load ptr, ptr %3, align 8, !dbg !662
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !662
  store i32 %10, ptr %6, align 4, !dbg !662
  %11 = load i32, ptr %4, align 4, !dbg !662
  %12 = icmp ne i32 %10, %11, !dbg !662
  br i1 %12, label %13, label %14, !dbg !662

13:                                               ; preds = %8
  br label %15, !dbg !662

14:                                               ; preds = %8
  call void @verification_spin_end(i32 noundef 1), !dbg !662
  br label %15, !dbg !662

15:                                               ; preds = %14, %13
  %16 = phi i32 [ 1, %13 ], [ 0, %14 ], !dbg !662
  %17 = icmp ne i32 %16, 0, !dbg !660
  br i1 %17, label %18, label %23, !dbg !660

18:                                               ; preds = %15
  br label %19, !dbg !664

19:                                               ; preds = %18
  br label %20, !dbg !666

20:                                               ; preds = %19
  %21 = load i32, ptr %6, align 4, !dbg !668
  store i32 %21, ptr %5, align 4, !dbg !669
  br label %22, !dbg !670

22:                                               ; preds = %20
  call void @verification_spin_end(i32 noundef 0), !dbg !662
  br label %8, !dbg !662, !llvm.loop !671

23:                                               ; preds = %15
  %24 = load i32, ptr %5, align 4, !dbg !673
  ret i32 %24, !dbg !674
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !675 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !678, !DIExpression(), !679)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !680, !DIExpression(), !681)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !682, !srcloc !683
  %6 = load ptr, ptr %3, align 8, !dbg !684
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !685
  %8 = load i32, ptr %4, align 4, !dbg !686
  store i32 %8, ptr %5, align 4, !dbg !687
  %9 = load i32, ptr %5, align 4, !dbg !687
  store atomic i32 %9, ptr %7 release, align 4, !dbg !687
  call void asm sideeffect "", "~{memory}"() #5, !dbg !688, !srcloc !689
  ret void, !dbg !690
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_begin() #0 !dbg !691 {
  ret void, !dbg !692
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_start() #0 !dbg !693 {
  ret void, !dbg !694
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !695 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !698, !DIExpression(), !699)
  ret void, !dbg !700
}

declare void @__VERIFIER_assume(i32 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !701 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !702, !DIExpression(), !703)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !704, !DIExpression(), !705)
    #dbg_declare(ptr %5, !706, !DIExpression(), !707)
  %7 = load i32, ptr %4, align 4, !dbg !708
  store i32 %7, ptr %5, align 4, !dbg !707
    #dbg_declare(ptr %6, !709, !DIExpression(), !710)
  store i32 0, ptr %6, align 4, !dbg !710
  call void @verification_loop_begin(), !dbg !711
  br label %8, !dbg !711

8:                                                ; preds = %22, %2
  call void @verification_spin_start(), !dbg !713
  %9 = load ptr, ptr %3, align 8, !dbg !713
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !713
  store i32 %10, ptr %6, align 4, !dbg !713
  %11 = load i32, ptr %4, align 4, !dbg !713
  %12 = icmp ne i32 %10, %11, !dbg !713
  br i1 %12, label %13, label %14, !dbg !713

13:                                               ; preds = %8
  br label %15, !dbg !713

14:                                               ; preds = %8
  call void @verification_spin_end(i32 noundef 1), !dbg !713
  br label %15, !dbg !713

15:                                               ; preds = %14, %13
  %16 = phi i32 [ 1, %13 ], [ 0, %14 ], !dbg !713
  %17 = icmp ne i32 %16, 0, !dbg !711
  br i1 %17, label %18, label %23, !dbg !711

18:                                               ; preds = %15
  br label %19, !dbg !715

19:                                               ; preds = %18
  br label %20, !dbg !717

20:                                               ; preds = %19
  %21 = load i32, ptr %6, align 4, !dbg !719
  store i32 %21, ptr %5, align 4, !dbg !720
  br label %22, !dbg !721

22:                                               ; preds = %20
  call void @verification_spin_end(i32 noundef 0), !dbg !713
  br label %8, !dbg !713, !llvm.loop !722

23:                                               ; preds = %15
  %24 = load i32, ptr %5, align 4, !dbg !724
  ret i32 %24, !dbg !725
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_get_add_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !726 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !727, !DIExpression(), !728)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !729, !DIExpression(), !730)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !731, !srcloc !732
    #dbg_declare(ptr %5, !733, !DIExpression(), !734)
  %8 = load ptr, ptr %3, align 8, !dbg !735
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !736
  %10 = load i32, ptr %4, align 4, !dbg !737
  store i32 %10, ptr %6, align 4, !dbg !738
  %11 = load i32, ptr %6, align 4, !dbg !738
  %12 = atomicrmw add ptr %9, i32 %11 monotonic, align 4, !dbg !738
  store i32 %12, ptr %7, align 4, !dbg !738
  %13 = load i32, ptr %7, align 4, !dbg !738
  store i32 %13, ptr %5, align 4, !dbg !734
  call void asm sideeffect "", "~{memory}"() #5, !dbg !739, !srcloc !740
  %14 = load i32, ptr %5, align 4, !dbg !741
  ret i32 %14, !dbg !742
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !743 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !744, !DIExpression(), !745)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !746, !DIExpression(), !747)
  %5 = load ptr, ptr %3, align 8, !dbg !748
  %6 = load i32, ptr %4, align 4, !dbg !749
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !750
  ret void, !dbg !751
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !752 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !753, !DIExpression(), !754)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !755, !DIExpression(), !756)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !757, !srcloc !758
  %6 = load ptr, ptr %3, align 8, !dbg !759
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !760
  %8 = load i32, ptr %4, align 4, !dbg !761
  store i32 %8, ptr %5, align 4, !dbg !762
  %9 = load i32, ptr %5, align 4, !dbg !762
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !762
  call void asm sideeffect "", "~{memory}"() #5, !dbg !763, !srcloc !764
  ret void, !dbg !765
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
!1 = distinct !DIGlobalVariable(name: "g_val", scope: !2, file: !32, line: 50, type: !98, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !13, globals: !29, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/queue/bounded_mpmc_check_empty.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "45e9082fbec2fe9f7f7aefea77b9b0d1")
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
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !15, line: 37, baseType: !16)
!15 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !17, line: 79, baseType: !18)
!17 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!18 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !15, line: 43, baseType: !22)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !23, line: 18, baseType: !18)
!23 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !15, line: 35, baseType: !25)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !26, line: 26, baseType: !27)
!26 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !28, line: 42, baseType: !7)
!28 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!29 = !{!30, !37, !42, !48, !53, !58, !63, !68, !73, !78, !0, !96, !99, !101, !104, !109, !114, !119, !124}
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !32, line: 87, type: !33, isLocal: true, isDefinition: true)
!32 = !DIFile(filename: "libvsync/test/queue/bounded_mpmc_check_empty.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "45e9082fbec2fe9f7f7aefea77b9b0d1")
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 112, elements: !35)
!34 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!35 = !{!36}
!36 = !DISubrange(count: 14)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(scope: null, file: !32, line: 87, type: !39, isLocal: true, isDefinition: true)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 416, elements: !40)
!40 = !{!41}
!41 = !DISubrange(count: 52)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !32, line: 87, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 168, elements: !46)
!45 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !34)
!46 = !{!47}
!47 = !DISubrange(count: 21)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !32, line: 89, type: !50, isLocal: true, isDefinition: true)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 128, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 16)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !32, line: 129, type: !55, isLocal: true, isDefinition: true)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 136, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 17)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(scope: null, file: !32, line: 129, type: !60, isLocal: true, isDefinition: true)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 120, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 15)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !32, line: 131, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 104, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 13)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !32, line: 135, type: !70, isLocal: true, isDefinition: true)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 216, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 27)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(name: "g_buf", scope: !2, file: !32, line: 47, type: !75, isLocal: false, isDefinition: true)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 256, elements: !76)
!76 = !{!77}
!77 = !DISubrange(count: 4)
!78 = !DIGlobalVariableExpression(var: !79, expr: !DIExpression())
!79 = distinct !DIGlobalVariable(name: "g_queue", scope: !2, file: !32, line: 48, type: !80, isLocal: false, isDefinition: true)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_mpmc_t", file: !81, line: 40, baseType: !82)
!81 = !DIFile(filename: "libvsync/include/vsync/queue/bounded_mpmc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0ec10f013cd01e09b89287774515690b")
!82 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bounded_mpmc_s", file: !81, line: 31, size: 256, elements: !83)
!83 = !{!84, !90, !91, !92, !93, !95}
!84 = !DIDerivedType(tag: DW_TAG_member, name: "phead", scope: !82, file: !81, line: 32, baseType: !85, size: 32, align: 32)
!85 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !86, line: 35, baseType: !87)
!86 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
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
!97 = distinct !DIGlobalVariable(name: "g_ret", scope: !2, file: !32, line: 51, type: !98, isLocal: false, isDefinition: true)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 256, elements: !76)
!99 = !DIGlobalVariableExpression(var: !100, expr: !DIExpression())
!100 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !32, line: 52, type: !85, isLocal: false, isDefinition: true)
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
!142 = distinct !DISubprogram(name: "writer", scope: !32, file: !32, line: 55, type: !143, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !145)
!143 = !DISubroutineType(types: !144)
!144 = !{!19, !19}
!145 = !{}
!146 = !DILocalVariable(name: "arg", arg: 1, scope: !142, file: !32, line: 55, type: !19)
!147 = !DILocation(line: 55, column: 14, scope: !142)
!148 = !DILocalVariable(name: "tid", scope: !142, file: !32, line: 57, type: !14)
!149 = !DILocation(line: 57, column: 16, scope: !142)
!150 = !DILocation(line: 57, column: 34, scope: !142)
!151 = !DILocation(line: 57, column: 22, scope: !142)
!152 = !DILocalVariable(name: "xbo", scope: !142, file: !32, line: 59, type: !153)
!153 = !DIDerivedType(tag: DW_TAG_typedef, name: "xbo_t", file: !154, line: 49, baseType: !155)
!154 = !DIFile(filename: "libvsync/include/vsync/utils/xbo.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "84aa17cfb54b01dfe80c8934c3eb1805")
!155 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "xbo_s", file: !154, line: 45, size: 128, elements: !156)
!156 = !{!157, !158, !159, !160}
!157 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !155, file: !154, line: 46, baseType: !24, size: 32)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !155, file: !154, line: 46, baseType: !24, size: 32, offset: 32)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "factor", scope: !155, file: !154, line: 47, baseType: !24, size: 32, offset: 64)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !155, file: !154, line: 48, baseType: !24, size: 32, offset: 96)
!161 = !DILocation(line: 59, column: 11, scope: !142)
!162 = !DILocation(line: 60, column: 5, scope: !142)
!163 = !DILocalVariable(name: "i", scope: !164, file: !32, line: 62, type: !21)
!164 = distinct !DILexicalBlock(scope: !142, file: !32, line: 62, column: 5)
!165 = !DILocation(line: 62, column: 18, scope: !164)
!166 = !DILocation(line: 62, column: 10, scope: !164)
!167 = !DILocation(line: 62, column: 25, scope: !168)
!168 = distinct !DILexicalBlock(scope: !164, file: !32, line: 62, column: 5)
!169 = !DILocation(line: 62, column: 27, scope: !168)
!170 = !DILocation(line: 62, column: 5, scope: !164)
!171 = !DILocalVariable(name: "idx", scope: !172, file: !32, line: 63, type: !21)
!172 = distinct !DILexicalBlock(scope: !168, file: !32, line: 62, column: 42)
!173 = !DILocation(line: 63, column: 17, scope: !172)
!174 = !DILocation(line: 63, column: 23, scope: !172)
!175 = !DILocation(line: 63, column: 27, scope: !172)
!176 = !DILocation(line: 63, column: 38, scope: !172)
!177 = !DILocation(line: 63, column: 36, scope: !172)
!178 = !DILocation(line: 64, column: 23, scope: !172)
!179 = !DILocation(line: 64, column: 27, scope: !172)
!180 = !DILocation(line: 64, column: 42, scope: !172)
!181 = !DILocation(line: 64, column: 40, scope: !172)
!182 = !DILocation(line: 64, column: 44, scope: !172)
!183 = !DILocation(line: 64, column: 15, scope: !172)
!184 = !DILocation(line: 64, column: 9, scope: !172)
!185 = !DILocation(line: 64, column: 21, scope: !172)
!186 = !DILocation(line: 65, column: 9, scope: !172)
!187 = !DILocation(line: 65, column: 50, scope: !172)
!188 = !DILocation(line: 65, column: 44, scope: !172)
!189 = !DILocation(line: 65, column: 16, scope: !172)
!190 = !DILocation(line: 65, column: 56, scope: !172)
!191 = !DILocation(line: 67, column: 13, scope: !192)
!192 = distinct !DILexicalBlock(scope: !172, file: !32, line: 65, column: 77)
!193 = distinct !{!193, !186, !194, !195}
!194 = !DILocation(line: 68, column: 9, scope: !172)
!195 = !{!"llvm.loop.mustprogress"}
!196 = !DILocation(line: 69, column: 9, scope: !172)
!197 = !DILocation(line: 70, column: 5, scope: !172)
!198 = !DILocation(line: 62, column: 38, scope: !168)
!199 = !DILocation(line: 62, column: 5, scope: !168)
!200 = distinct !{!200, !170, !201, !195}
!201 = !DILocation(line: 70, column: 5, scope: !164)
!202 = !DILocation(line: 71, column: 5, scope: !142)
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
!277 = distinct !DISubprogram(name: "verification_ignore", scope: !278, file: !278, line: 18, type: !279, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!278 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!279 = !DISubroutineType(types: !280)
!280 = !{null}
!281 = !DILocation(line: 20, column: 5, scope: !277)
!282 = !DILocation(line: 21, column: 1, scope: !277)
!283 = distinct !DISubprogram(name: "xbo_reset", scope: !154, file: !154, line: 106, type: !284, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!284 = !DISubroutineType(types: !285)
!285 = !{null, !206}
!286 = !DILocalVariable(name: "xbo", arg: 1, scope: !283, file: !154, line: 106, type: !206)
!287 = !DILocation(line: 106, column: 18, scope: !283)
!288 = !DILocation(line: 111, column: 1, scope: !283)
!289 = distinct !DISubprogram(name: "reader", scope: !32, file: !32, line: 75, type: !143, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !145)
!290 = !DILocalVariable(name: "arg", arg: 1, scope: !289, file: !32, line: 75, type: !19)
!291 = !DILocation(line: 75, column: 14, scope: !289)
!292 = !DILocalVariable(name: "tid", scope: !289, file: !32, line: 77, type: !14)
!293 = !DILocation(line: 77, column: 16, scope: !289)
!294 = !DILocation(line: 77, column: 34, scope: !289)
!295 = !DILocation(line: 77, column: 22, scope: !289)
!296 = !DILocation(line: 78, column: 5, scope: !289)
!297 = !DILocation(line: 78, column: 5, scope: !298)
!298 = distinct !DILexicalBlock(scope: !289, file: !32, line: 78, column: 5)
!299 = !DILocation(line: 78, column: 5, scope: !300)
!300 = distinct !DILexicalBlock(scope: !298, file: !32, line: 78, column: 5)
!301 = !DILocation(line: 78, column: 5, scope: !302)
!302 = distinct !DILexicalBlock(scope: !300, file: !32, line: 78, column: 5)
!303 = !DILocalVariable(name: "xbo", scope: !289, file: !32, line: 80, type: !153)
!304 = !DILocation(line: 80, column: 11, scope: !289)
!305 = !DILocation(line: 81, column: 5, scope: !289)
!306 = !DILocation(line: 83, column: 5, scope: !289)
!307 = !DILocalVariable(name: "r", scope: !308, file: !32, line: 84, type: !19)
!308 = distinct !DILexicalBlock(scope: !289, file: !32, line: 83, column: 8)
!309 = !DILocation(line: 84, column: 15, scope: !308)
!310 = !DILocation(line: 85, column: 13, scope: !311)
!311 = distinct !DILexicalBlock(scope: !308, file: !32, line: 85, column: 13)
!312 = !DILocation(line: 85, column: 44, scope: !311)
!313 = !DILocation(line: 85, column: 13, scope: !308)
!314 = !DILocalVariable(name: "idx", scope: !315, file: !32, line: 86, type: !24)
!315 = distinct !DILexicalBlock(scope: !311, file: !32, line: 85, column: 65)
!316 = !DILocation(line: 86, column: 23, scope: !315)
!317 = !DILocation(line: 86, column: 29, scope: !315)
!318 = !DILocation(line: 87, column: 13, scope: !319)
!319 = distinct !DILexicalBlock(scope: !320, file: !32, line: 87, column: 13)
!320 = distinct !DILexicalBlock(scope: !315, file: !32, line: 87, column: 13)
!321 = !DILocation(line: 87, column: 13, scope: !320)
!322 = !DILocation(line: 88, column: 38, scope: !315)
!323 = !DILocation(line: 88, column: 26, scope: !315)
!324 = !DILocation(line: 88, column: 19, scope: !315)
!325 = !DILocation(line: 88, column: 13, scope: !315)
!326 = !DILocation(line: 88, column: 24, scope: !315)
!327 = !DILocation(line: 89, column: 13, scope: !328)
!328 = distinct !DILexicalBlock(scope: !329, file: !32, line: 89, column: 13)
!329 = distinct !DILexicalBlock(scope: !315, file: !32, line: 89, column: 13)
!330 = !DILocation(line: 89, column: 13, scope: !329)
!331 = !DILocation(line: 90, column: 9, scope: !315)
!332 = !DILocation(line: 92, column: 13, scope: !333)
!333 = distinct !DILexicalBlock(scope: !311, file: !32, line: 90, column: 16)
!334 = !DILocation(line: 94, column: 9, scope: !308)
!335 = !DILocation(line: 95, column: 5, scope: !308)
!336 = !DILocation(line: 95, column: 14, scope: !289)
!337 = !DILocation(line: 95, column: 42, scope: !289)
!338 = distinct !{!338, !306, !339, !195}
!339 = !DILocation(line: 95, column: 57, scope: !289)
!340 = !DILocation(line: 97, column: 5, scope: !289)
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
!398 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!399 = !DISubroutineType(types: !400)
!400 = !{!24, !401}
!401 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64)
!402 = !DILocalVariable(name: "a", arg: 1, scope: !397, file: !398, line: 2517, type: !401)
!403 = !DILocation(line: 2517, column: 36, scope: !397)
!404 = !DILocation(line: 2519, column: 34, scope: !397)
!405 = !DILocation(line: 2519, column: 12, scope: !397)
!406 = !DILocation(line: 2519, column: 5, scope: !397)
!407 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !408, file: !408, line: 201, type: !399, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!408 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!409 = !DILocalVariable(name: "a", arg: 1, scope: !407, file: !408, line: 201, type: !401)
!410 = !DILocation(line: 201, column: 33, scope: !407)
!411 = !DILocation(line: 203, column: 5, scope: !407)
!412 = !{i64 2148172316}
!413 = !DILocalVariable(name: "tmp", scope: !407, file: !408, line: 204, type: !24)
!414 = !DILocation(line: 204, column: 15, scope: !407)
!415 = !DILocation(line: 205, column: 10, scope: !407)
!416 = !DILocation(line: 205, column: 13, scope: !407)
!417 = !DILocation(line: 204, column: 32, scope: !407)
!418 = !DILocation(line: 206, column: 5, scope: !407)
!419 = !{i64 2148172362}
!420 = !DILocation(line: 207, column: 12, scope: !407)
!421 = !DILocation(line: 207, column: 5, scope: !407)
!422 = distinct !DISubprogram(name: "main", scope: !32, file: !32, line: 101, type: !138, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !145)
!423 = !DILocation(line: 103, column: 5, scope: !422)
!424 = !DILocalVariable(name: "t", scope: !422, file: !32, line: 105, type: !425)
!425 = !DICompositeType(tag: DW_TAG_array_type, baseType: !426, size: 256, elements: !76)
!426 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !427, line: 27, baseType: !18)
!427 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!428 = !DILocation(line: 105, column: 15, scope: !422)
!429 = !DILocalVariable(name: "i", scope: !430, file: !32, line: 107, type: !14)
!430 = distinct !DILexicalBlock(scope: !422, file: !32, line: 107, column: 5)
!431 = !DILocation(line: 107, column: 21, scope: !430)
!432 = !DILocation(line: 107, column: 10, scope: !430)
!433 = !DILocation(line: 107, column: 28, scope: !434)
!434 = distinct !DILexicalBlock(scope: !430, file: !32, line: 107, column: 5)
!435 = !DILocation(line: 107, column: 30, scope: !434)
!436 = !DILocation(line: 107, column: 5, scope: !430)
!437 = !DILocation(line: 108, column: 33, scope: !438)
!438 = distinct !DILexicalBlock(scope: !434, file: !32, line: 107, column: 47)
!439 = !DILocation(line: 108, column: 31, scope: !438)
!440 = !DILocation(line: 108, column: 56, scope: !438)
!441 = !DILocation(line: 108, column: 48, scope: !438)
!442 = !DILocation(line: 108, column: 15, scope: !438)
!443 = !DILocation(line: 109, column: 5, scope: !438)
!444 = !DILocation(line: 107, column: 43, scope: !434)
!445 = !DILocation(line: 107, column: 5, scope: !434)
!446 = distinct !{!446, !436, !447, !195}
!447 = !DILocation(line: 109, column: 5, scope: !430)
!448 = !DILocalVariable(name: "i", scope: !449, file: !32, line: 110, type: !14)
!449 = distinct !DILexicalBlock(scope: !422, file: !32, line: 110, column: 5)
!450 = !DILocation(line: 110, column: 21, scope: !449)
!451 = !DILocation(line: 110, column: 10, scope: !449)
!452 = !DILocation(line: 110, column: 28, scope: !453)
!453 = distinct !DILexicalBlock(scope: !449, file: !32, line: 110, column: 5)
!454 = !DILocation(line: 110, column: 30, scope: !453)
!455 = !DILocation(line: 110, column: 5, scope: !449)
!456 = !DILocation(line: 111, column: 44, scope: !457)
!457 = distinct !DILexicalBlock(scope: !453, file: !32, line: 110, column: 47)
!458 = !DILocation(line: 111, column: 42, scope: !457)
!459 = !DILocation(line: 111, column: 31, scope: !457)
!460 = !DILocation(line: 111, column: 67, scope: !457)
!461 = !DILocation(line: 111, column: 59, scope: !457)
!462 = !DILocation(line: 111, column: 15, scope: !457)
!463 = !DILocation(line: 112, column: 5, scope: !457)
!464 = !DILocation(line: 110, column: 43, scope: !453)
!465 = !DILocation(line: 110, column: 5, scope: !453)
!466 = distinct !{!466, !455, !467, !195}
!467 = !DILocation(line: 112, column: 5, scope: !449)
!468 = !DILocalVariable(name: "i", scope: !469, file: !32, line: 114, type: !14)
!469 = distinct !DILexicalBlock(scope: !422, file: !32, line: 114, column: 5)
!470 = !DILocation(line: 114, column: 21, scope: !469)
!471 = !DILocation(line: 114, column: 10, scope: !469)
!472 = !DILocation(line: 114, column: 28, scope: !473)
!473 = distinct !DILexicalBlock(scope: !469, file: !32, line: 114, column: 5)
!474 = !DILocation(line: 114, column: 30, scope: !473)
!475 = !DILocation(line: 114, column: 5, scope: !469)
!476 = !DILocation(line: 115, column: 30, scope: !477)
!477 = distinct !DILexicalBlock(scope: !473, file: !32, line: 114, column: 47)
!478 = !DILocation(line: 115, column: 28, scope: !477)
!479 = !DILocation(line: 115, column: 15, scope: !477)
!480 = !DILocation(line: 116, column: 5, scope: !477)
!481 = !DILocation(line: 114, column: 43, scope: !473)
!482 = !DILocation(line: 114, column: 5, scope: !473)
!483 = distinct !{!483, !475, !484, !195}
!484 = !DILocation(line: 116, column: 5, scope: !469)
!485 = !DILocalVariable(name: "found", scope: !422, file: !32, line: 119, type: !140)
!486 = !DILocation(line: 119, column: 9, scope: !422)
!487 = !DILocalVariable(name: "i", scope: !488, file: !32, line: 120, type: !140)
!488 = distinct !DILexicalBlock(scope: !422, file: !32, line: 120, column: 5)
!489 = !DILocation(line: 120, column: 14, scope: !488)
!490 = !DILocation(line: 120, column: 10, scope: !488)
!491 = !DILocation(line: 120, column: 21, scope: !492)
!492 = distinct !DILexicalBlock(scope: !488, file: !32, line: 120, column: 5)
!493 = !DILocation(line: 120, column: 23, scope: !492)
!494 = !DILocation(line: 120, column: 5, scope: !488)
!495 = !DILocalVariable(name: "j", scope: !496, file: !32, line: 121, type: !140)
!496 = distinct !DILexicalBlock(scope: !497, file: !32, line: 121, column: 9)
!497 = distinct !DILexicalBlock(scope: !492, file: !32, line: 120, column: 44)
!498 = !DILocation(line: 121, column: 18, scope: !496)
!499 = !DILocation(line: 121, column: 14, scope: !496)
!500 = !DILocation(line: 121, column: 25, scope: !501)
!501 = distinct !DILexicalBlock(scope: !496, file: !32, line: 121, column: 9)
!502 = !DILocation(line: 121, column: 27, scope: !501)
!503 = !DILocation(line: 121, column: 9, scope: !496)
!504 = !DILocation(line: 122, column: 23, scope: !505)
!505 = distinct !DILexicalBlock(scope: !506, file: !32, line: 122, column: 17)
!506 = distinct !DILexicalBlock(scope: !501, file: !32, line: 121, column: 48)
!507 = !DILocation(line: 122, column: 17, scope: !505)
!508 = !DILocation(line: 122, column: 35, scope: !505)
!509 = !DILocation(line: 122, column: 29, scope: !505)
!510 = !DILocation(line: 122, column: 26, scope: !505)
!511 = !DILocation(line: 122, column: 17, scope: !506)
!512 = !DILocation(line: 123, column: 23, scope: !513)
!513 = distinct !DILexicalBlock(scope: !505, file: !32, line: 122, column: 39)
!514 = !DILocation(line: 123, column: 17, scope: !513)
!515 = !DILocation(line: 123, column: 26, scope: !513)
!516 = !DILocation(line: 124, column: 22, scope: !513)
!517 = !DILocation(line: 125, column: 17, scope: !513)
!518 = !DILocation(line: 127, column: 9, scope: !506)
!519 = !DILocation(line: 121, column: 44, scope: !501)
!520 = !DILocation(line: 121, column: 9, scope: !501)
!521 = distinct !{!521, !503, !522, !195}
!522 = !DILocation(line: 127, column: 9, scope: !496)
!523 = !DILocation(line: 128, column: 5, scope: !497)
!524 = !DILocation(line: 120, column: 40, scope: !492)
!525 = !DILocation(line: 120, column: 5, scope: !492)
!526 = distinct !{!526, !494, !527, !195}
!527 = !DILocation(line: 128, column: 5, scope: !488)
!528 = !DILocation(line: 129, column: 5, scope: !529)
!529 = distinct !DILexicalBlock(scope: !530, file: !32, line: 129, column: 5)
!530 = distinct !DILexicalBlock(scope: !422, file: !32, line: 129, column: 5)
!531 = !DILocation(line: 129, column: 5, scope: !530)
!532 = !DILocalVariable(name: "x", scope: !422, file: !32, line: 130, type: !24)
!533 = !DILocation(line: 130, column: 15, scope: !422)
!534 = !DILocation(line: 130, column: 19, scope: !422)
!535 = !DILocation(line: 131, column: 5, scope: !536)
!536 = distinct !DILexicalBlock(scope: !537, file: !32, line: 131, column: 5)
!537 = distinct !DILexicalBlock(scope: !422, file: !32, line: 131, column: 5)
!538 = !DILocation(line: 131, column: 5, scope: !537)
!539 = !DILocalVariable(name: "r", scope: !422, file: !32, line: 133, type: !19)
!540 = !DILocation(line: 133, column: 11, scope: !422)
!541 = !DILocalVariable(name: "ret", scope: !422, file: !32, line: 134, type: !219)
!542 = !DILocation(line: 134, column: 19, scope: !422)
!543 = !DILocation(line: 134, column: 25, scope: !422)
!544 = !DILocation(line: 135, column: 5, scope: !545)
!545 = distinct !DILexicalBlock(scope: !546, file: !32, line: 135, column: 5)
!546 = distinct !DILexicalBlock(scope: !422, file: !32, line: 135, column: 5)
!547 = !DILocation(line: 135, column: 5, scope: !546)
!548 = !DILocation(line: 137, column: 5, scope: !422)
!549 = !DILocation(line: 137, column: 5, scope: !550)
!550 = distinct !DILexicalBlock(scope: !422, file: !32, line: 137, column: 5)
!551 = !DILocation(line: 137, column: 5, scope: !552)
!552 = distinct !DILexicalBlock(scope: !550, file: !32, line: 137, column: 5)
!553 = !DILocation(line: 137, column: 5, scope: !554)
!554 = distinct !DILexicalBlock(scope: !552, file: !32, line: 137, column: 5)
!555 = !DILocation(line: 137, column: 5, scope: !556)
!556 = distinct !DILexicalBlock(scope: !554, file: !32, line: 137, column: 5)
!557 = !DILocation(line: 137, column: 5, scope: !558)
!558 = distinct !DILexicalBlock(scope: !556, file: !32, line: 137, column: 5)
!559 = !DILocation(line: 139, column: 5, scope: !422)
!560 = distinct !DISubprogram(name: "bounded_mpmc_init", scope: !81, file: !81, line: 50, type: !561, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!561 = !DISubroutineType(types: !562)
!562 = !{null, !220, !94, !24}
!563 = !DILocalVariable(name: "q", arg: 1, scope: !560, file: !81, line: 50, type: !220)
!564 = !DILocation(line: 50, column: 35, scope: !560)
!565 = !DILocalVariable(name: "b", arg: 2, scope: !560, file: !81, line: 50, type: !94)
!566 = !DILocation(line: 50, column: 45, scope: !560)
!567 = !DILocalVariable(name: "s", arg: 3, scope: !560, file: !81, line: 50, type: !24)
!568 = !DILocation(line: 50, column: 58, scope: !560)
!569 = !DILocation(line: 52, column: 5, scope: !570)
!570 = distinct !DILexicalBlock(scope: !571, file: !81, line: 52, column: 5)
!571 = distinct !DILexicalBlock(scope: !560, file: !81, line: 52, column: 5)
!572 = !DILocation(line: 52, column: 5, scope: !571)
!573 = !DILocation(line: 53, column: 5, scope: !574)
!574 = distinct !DILexicalBlock(scope: !575, file: !81, line: 53, column: 5)
!575 = distinct !DILexicalBlock(scope: !560, file: !81, line: 53, column: 5)
!576 = !DILocation(line: 53, column: 5, scope: !575)
!577 = !DILocation(line: 55, column: 15, scope: !560)
!578 = !DILocation(line: 55, column: 5, scope: !560)
!579 = !DILocation(line: 55, column: 8, scope: !560)
!580 = !DILocation(line: 55, column: 13, scope: !560)
!581 = !DILocation(line: 56, column: 15, scope: !560)
!582 = !DILocation(line: 56, column: 5, scope: !560)
!583 = !DILocation(line: 56, column: 8, scope: !560)
!584 = !DILocation(line: 56, column: 13, scope: !560)
!585 = !DILocation(line: 57, column: 21, scope: !560)
!586 = !DILocation(line: 57, column: 24, scope: !560)
!587 = !DILocation(line: 57, column: 5, scope: !560)
!588 = !DILocation(line: 58, column: 21, scope: !560)
!589 = !DILocation(line: 58, column: 24, scope: !560)
!590 = !DILocation(line: 58, column: 5, scope: !560)
!591 = !DILocation(line: 59, column: 21, scope: !560)
!592 = !DILocation(line: 59, column: 24, scope: !560)
!593 = !DILocation(line: 59, column: 5, scope: !560)
!594 = !DILocation(line: 60, column: 21, scope: !560)
!595 = !DILocation(line: 60, column: 24, scope: !560)
!596 = !DILocation(line: 60, column: 5, scope: !560)
!597 = !DILocation(line: 61, column: 1, scope: !560)
!598 = distinct !DISubprogram(name: "vatomic32_read", scope: !408, file: !408, line: 171, type: !399, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!599 = !DILocalVariable(name: "a", arg: 1, scope: !598, file: !408, line: 171, type: !401)
!600 = !DILocation(line: 171, column: 29, scope: !598)
!601 = !DILocation(line: 173, column: 5, scope: !598)
!602 = !{i64 2148172148}
!603 = !DILocalVariable(name: "tmp", scope: !598, file: !408, line: 174, type: !24)
!604 = !DILocation(line: 174, column: 15, scope: !598)
!605 = !DILocation(line: 175, column: 10, scope: !598)
!606 = !DILocation(line: 175, column: 13, scope: !598)
!607 = !DILocation(line: 174, column: 32, scope: !598)
!608 = !DILocation(line: 176, column: 5, scope: !598)
!609 = !{i64 2148172194}
!610 = !DILocation(line: 177, column: 12, scope: !598)
!611 = !DILocation(line: 177, column: 5, scope: !598)
!612 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !408, file: !408, line: 186, type: !399, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!613 = !DILocalVariable(name: "a", arg: 1, scope: !612, file: !408, line: 186, type: !401)
!614 = !DILocation(line: 186, column: 33, scope: !612)
!615 = !DILocation(line: 188, column: 5, scope: !612)
!616 = !{i64 2148172232}
!617 = !DILocalVariable(name: "tmp", scope: !612, file: !408, line: 189, type: !24)
!618 = !DILocation(line: 189, column: 15, scope: !612)
!619 = !DILocation(line: 190, column: 10, scope: !612)
!620 = !DILocation(line: 190, column: 13, scope: !612)
!621 = !DILocation(line: 189, column: 32, scope: !612)
!622 = !DILocation(line: 191, column: 5, scope: !612)
!623 = !{i64 2148172278}
!624 = !DILocation(line: 192, column: 12, scope: !612)
!625 = !DILocation(line: 192, column: 5, scope: !612)
!626 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rel", scope: !408, file: !408, line: 1127, type: !627, scopeLine: 1128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!627 = !DISubroutineType(types: !628)
!628 = !{!24, !401, !24, !24}
!629 = !DILocalVariable(name: "a", arg: 1, scope: !626, file: !408, line: 1127, type: !401)
!630 = !DILocation(line: 1127, column: 36, scope: !626)
!631 = !DILocalVariable(name: "e", arg: 2, scope: !626, file: !408, line: 1127, type: !24)
!632 = !DILocation(line: 1127, column: 49, scope: !626)
!633 = !DILocalVariable(name: "v", arg: 3, scope: !626, file: !408, line: 1127, type: !24)
!634 = !DILocation(line: 1127, column: 62, scope: !626)
!635 = !DILocalVariable(name: "exp", scope: !626, file: !408, line: 1129, type: !24)
!636 = !DILocation(line: 1129, column: 15, scope: !626)
!637 = !DILocation(line: 1129, column: 32, scope: !626)
!638 = !DILocation(line: 1130, column: 5, scope: !626)
!639 = !{i64 2148177604}
!640 = !DILocation(line: 1131, column: 34, scope: !626)
!641 = !DILocation(line: 1131, column: 37, scope: !626)
!642 = !DILocation(line: 1131, column: 58, scope: !626)
!643 = !DILocation(line: 1131, column: 5, scope: !626)
!644 = !DILocation(line: 1134, column: 5, scope: !626)
!645 = !{i64 2148177658}
!646 = !DILocation(line: 1135, column: 12, scope: !626)
!647 = !DILocation(line: 1135, column: 5, scope: !626)
!648 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !398, file: !398, line: 4390, type: !649, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!649 = !DISubroutineType(types: !650)
!650 = !{!24, !401, !24}
!651 = !DILocalVariable(name: "a", arg: 1, scope: !648, file: !398, line: 4390, type: !401)
!652 = !DILocation(line: 4390, column: 37, scope: !648)
!653 = !DILocalVariable(name: "c", arg: 2, scope: !648, file: !398, line: 4390, type: !24)
!654 = !DILocation(line: 4390, column: 50, scope: !648)
!655 = !DILocalVariable(name: "ret", scope: !648, file: !398, line: 4392, type: !24)
!656 = !DILocation(line: 4392, column: 15, scope: !648)
!657 = !DILocation(line: 4392, column: 21, scope: !648)
!658 = !DILocalVariable(name: "o", scope: !648, file: !398, line: 4393, type: !24)
!659 = !DILocation(line: 4393, column: 15, scope: !648)
!660 = !DILocation(line: 4394, column: 5, scope: !661)
!661 = distinct !DILexicalBlock(scope: !648, file: !398, line: 4394, column: 5)
!662 = !DILocation(line: 4394, column: 5, scope: !663)
!663 = distinct !DILexicalBlock(scope: !661, file: !398, line: 4394, column: 5)
!664 = !DILocation(line: 4395, column: 9, scope: !665)
!665 = distinct !DILexicalBlock(scope: !663, file: !398, line: 4394, column: 52)
!666 = !DILocation(line: 4395, column: 9, scope: !667)
!667 = distinct !DILexicalBlock(scope: !665, file: !398, line: 4395, column: 9)
!668 = !DILocation(line: 4396, column: 15, scope: !665)
!669 = !DILocation(line: 4396, column: 13, scope: !665)
!670 = !DILocation(line: 4397, column: 5, scope: !665)
!671 = distinct !{!671, !660, !672, !195}
!672 = !DILocation(line: 4397, column: 5, scope: !661)
!673 = !DILocation(line: 4398, column: 12, scope: !648)
!674 = !DILocation(line: 4398, column: 5, scope: !648)
!675 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !408, file: !408, line: 446, type: !676, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!676 = !DISubroutineType(types: !677)
!677 = !{null, !401, !24}
!678 = !DILocalVariable(name: "a", arg: 1, scope: !675, file: !408, line: 446, type: !401)
!679 = !DILocation(line: 446, column: 34, scope: !675)
!680 = !DILocalVariable(name: "v", arg: 2, scope: !675, file: !408, line: 446, type: !24)
!681 = !DILocation(line: 446, column: 47, scope: !675)
!682 = !DILocation(line: 448, column: 5, scope: !675)
!683 = !{i64 2148173744}
!684 = !DILocation(line: 449, column: 23, scope: !675)
!685 = !DILocation(line: 449, column: 26, scope: !675)
!686 = !DILocation(line: 449, column: 30, scope: !675)
!687 = !DILocation(line: 449, column: 5, scope: !675)
!688 = !DILocation(line: 450, column: 5, scope: !675)
!689 = !{i64 2148173790}
!690 = !DILocation(line: 451, column: 1, scope: !675)
!691 = distinct !DISubprogram(name: "verification_loop_begin", scope: !278, file: !278, line: 28, type: !279, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!692 = !DILocation(line: 31, column: 1, scope: !691)
!693 = distinct !DISubprogram(name: "verification_spin_start", scope: !278, file: !278, line: 33, type: !279, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!694 = !DILocation(line: 36, column: 1, scope: !693)
!695 = distinct !DISubprogram(name: "verification_spin_end", scope: !278, file: !278, line: 38, type: !696, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!696 = !DISubroutineType(types: !697)
!697 = !{null, !140}
!698 = !DILocalVariable(name: "v", arg: 1, scope: !695, file: !278, line: 38, type: !140)
!699 = !DILocation(line: 38, column: 27, scope: !695)
!700 = !DILocation(line: 41, column: 1, scope: !695)
!701 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !398, file: !398, line: 4407, type: !649, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!702 = !DILocalVariable(name: "a", arg: 1, scope: !701, file: !398, line: 4407, type: !401)
!703 = !DILocation(line: 4407, column: 37, scope: !701)
!704 = !DILocalVariable(name: "c", arg: 2, scope: !701, file: !398, line: 4407, type: !24)
!705 = !DILocation(line: 4407, column: 50, scope: !701)
!706 = !DILocalVariable(name: "ret", scope: !701, file: !398, line: 4409, type: !24)
!707 = !DILocation(line: 4409, column: 15, scope: !701)
!708 = !DILocation(line: 4409, column: 21, scope: !701)
!709 = !DILocalVariable(name: "o", scope: !701, file: !398, line: 4410, type: !24)
!710 = !DILocation(line: 4410, column: 15, scope: !701)
!711 = !DILocation(line: 4411, column: 5, scope: !712)
!712 = distinct !DILexicalBlock(scope: !701, file: !398, line: 4411, column: 5)
!713 = !DILocation(line: 4411, column: 5, scope: !714)
!714 = distinct !DILexicalBlock(scope: !712, file: !398, line: 4411, column: 5)
!715 = !DILocation(line: 4412, column: 9, scope: !716)
!716 = distinct !DILexicalBlock(scope: !714, file: !398, line: 4411, column: 52)
!717 = !DILocation(line: 4412, column: 9, scope: !718)
!718 = distinct !DILexicalBlock(scope: !716, file: !398, line: 4412, column: 9)
!719 = !DILocation(line: 4413, column: 15, scope: !716)
!720 = !DILocation(line: 4413, column: 13, scope: !716)
!721 = !DILocation(line: 4414, column: 5, scope: !716)
!722 = distinct !{!722, !711, !723, !195}
!723 = !DILocation(line: 4414, column: 5, scope: !712)
!724 = !DILocation(line: 4415, column: 12, scope: !701)
!725 = !DILocation(line: 4415, column: 5, scope: !701)
!726 = distinct !DISubprogram(name: "vatomic32_get_add_rlx", scope: !408, file: !408, line: 2446, type: !649, scopeLine: 2447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!727 = !DILocalVariable(name: "a", arg: 1, scope: !726, file: !408, line: 2446, type: !401)
!728 = !DILocation(line: 2446, column: 36, scope: !726)
!729 = !DILocalVariable(name: "v", arg: 2, scope: !726, file: !408, line: 2446, type: !24)
!730 = !DILocation(line: 2446, column: 49, scope: !726)
!731 = !DILocation(line: 2448, column: 5, scope: !726)
!732 = !{i64 2148184856}
!733 = !DILocalVariable(name: "tmp", scope: !726, file: !408, line: 2449, type: !24)
!734 = !DILocation(line: 2449, column: 15, scope: !726)
!735 = !DILocation(line: 2450, column: 10, scope: !726)
!736 = !DILocation(line: 2450, column: 13, scope: !726)
!737 = !DILocation(line: 2450, column: 17, scope: !726)
!738 = !DILocation(line: 2449, column: 32, scope: !726)
!739 = !DILocation(line: 2451, column: 5, scope: !726)
!740 = !{i64 2148184902}
!741 = !DILocation(line: 2452, column: 12, scope: !726)
!742 = !DILocation(line: 2452, column: 5, scope: !726)
!743 = distinct !DISubprogram(name: "vatomic32_init", scope: !398, file: !398, line: 4190, type: !676, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!744 = !DILocalVariable(name: "a", arg: 1, scope: !743, file: !398, line: 4190, type: !401)
!745 = !DILocation(line: 4190, column: 29, scope: !743)
!746 = !DILocalVariable(name: "v", arg: 2, scope: !743, file: !398, line: 4190, type: !24)
!747 = !DILocation(line: 4190, column: 42, scope: !743)
!748 = !DILocation(line: 4192, column: 21, scope: !743)
!749 = !DILocation(line: 4192, column: 24, scope: !743)
!750 = !DILocation(line: 4192, column: 5, scope: !743)
!751 = !DILocation(line: 4193, column: 1, scope: !743)
!752 = distinct !DISubprogram(name: "vatomic32_write", scope: !408, file: !408, line: 433, type: !676, scopeLine: 434, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !145)
!753 = !DILocalVariable(name: "a", arg: 1, scope: !752, file: !408, line: 433, type: !401)
!754 = !DILocation(line: 433, column: 30, scope: !752)
!755 = !DILocalVariable(name: "v", arg: 2, scope: !752, file: !408, line: 433, type: !24)
!756 = !DILocation(line: 433, column: 43, scope: !752)
!757 = !DILocation(line: 435, column: 5, scope: !752)
!758 = !{i64 2148173660}
!759 = !DILocation(line: 436, column: 23, scope: !752)
!760 = !DILocation(line: 436, column: 26, scope: !752)
!761 = !DILocation(line: 436, column: 30, scope: !752)
!762 = !DILocation(line: 436, column: 5, scope: !752)
!763 = !DILocation(line: 437, column: 5, scope: !752)
!764 = !{i64 2148173706}
!765 = !DILocation(line: 438, column: 1, scope: !752)
