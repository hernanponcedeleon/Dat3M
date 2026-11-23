; ModuleID = 'benchmarks/ck/spsc_queue.c'
source_filename = "benchmarks/ck/spsc_queue.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.ck_fifo_spsc = type { %struct.ck_spinlock_fas, ptr, [56 x i8], %struct.ck_spinlock_fas, ptr, ptr, ptr }
%struct.ck_spinlock_fas = type { i32 }
%struct.point_s = type { i32, i32 }
%struct.ck_fifo_spsc_entry = type { ptr, ptr }

@queue = dso_local global %struct.ck_fifo_spsc zeroinitializer, align 4, !dbg !0
@.str = private unnamed_addr constant [20 x i8] c"NULL point received\00", align 1, !dbg !14
@.str.1 = private unnamed_addr constant [39 x i8] c"point != NULL && \22NULL point received\22\00", align 1, !dbg !20
@.str.2 = private unnamed_addr constant [27 x i8] c"benchmarks/ck/spsc_queue.c\00", align 1, !dbg !25
@__PRETTY_FUNCTION__.consumer = private unnamed_addr constant [23 x i8] c"void *consumer(void *)\00", align 1, !dbg !30
@.str.3 = private unnamed_addr constant [21 x i8] c"point->x == point->y\00", align 1, !dbg !36
@.str.4 = private unnamed_addr constant [14 x i8] c"point->y == 1\00", align 1, !dbg !41

; Function Attrs: noinline nounwind optnone
define dso_local ptr @producer(ptr noundef %0) #0 !dbg !73 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !77, !DIExpression(), !78)
    #dbg_declare(ptr %3, !79, !DIExpression(), !82)
  store i32 0, ptr %3, align 4, !dbg !82
  br label %7, !dbg !83

7:                                                ; preds = %28, %1
  %8 = load i32, ptr %3, align 4, !dbg !84
  %9 = icmp slt i32 %8, 3, !dbg !86
  br i1 %9, label %10, label %31, !dbg !87

10:                                               ; preds = %7
    #dbg_declare(ptr %4, !88, !DIExpression(), !96)
  %11 = call noalias ptr @malloc(i32 noundef 8) #6, !dbg !97
  store ptr %11, ptr %4, align 4, !dbg !96
  %12 = load ptr, ptr %4, align 4, !dbg !98
  %13 = icmp eq ptr %12, null, !dbg !100
  br i1 %13, label %14, label %15, !dbg !101

14:                                               ; preds = %10
  call void @exit(i32 noundef 1) #7, !dbg !102
  unreachable, !dbg !102

15:                                               ; preds = %10
  %16 = load ptr, ptr %4, align 4, !dbg !104
  %17 = getelementptr inbounds %struct.point_s, ptr %16, i32 0, i32 0, !dbg !105
  store i32 1, ptr %17, align 4, !dbg !106
  %18 = load ptr, ptr %4, align 4, !dbg !107
  %19 = getelementptr inbounds %struct.point_s, ptr %18, i32 0, i32 1, !dbg !108
  store i32 1, ptr %19, align 4, !dbg !109
    #dbg_declare(ptr %5, !110, !DIExpression(), !113)
  %20 = call noalias ptr @malloc(i32 noundef 8) #6, !dbg !114
  store ptr %20, ptr %5, align 4, !dbg !113
  %21 = load ptr, ptr %5, align 4, !dbg !115
  %22 = icmp eq ptr %21, null, !dbg !117
  br i1 %22, label %23, label %25, !dbg !118

23:                                               ; preds = %15
  %24 = load ptr, ptr %4, align 4, !dbg !119
  call void @free(ptr noundef %24) #8, !dbg !121
  call void @exit(i32 noundef 1) #7, !dbg !122
  unreachable, !dbg !122

25:                                               ; preds = %15
  %26 = load ptr, ptr %5, align 4, !dbg !123
  %27 = load ptr, ptr %4, align 4, !dbg !124
  call void @ck_fifo_spsc_enqueue(ptr noundef @queue, ptr noundef %26, ptr noundef %27), !dbg !125
  br label %28, !dbg !126

28:                                               ; preds = %25
  %29 = load i32, ptr %3, align 4, !dbg !127
  %30 = add nsw i32 %29, 1, !dbg !127
  store i32 %30, ptr %3, align 4, !dbg !127
  br label %7, !dbg !128, !llvm.loop !129

31:                                               ; preds = %7
    #dbg_declare(ptr %6, !132, !DIExpression(), !133)
  %32 = call noalias ptr @malloc(i32 noundef 8) #6, !dbg !134
  store ptr %32, ptr %6, align 4, !dbg !133
  %33 = load ptr, ptr %6, align 4, !dbg !135
  %34 = icmp eq ptr %33, null, !dbg !137
  br i1 %34, label %35, label %36, !dbg !138

35:                                               ; preds = %31
  call void @exit(i32 noundef 1) #7, !dbg !139
  unreachable, !dbg !139

36:                                               ; preds = %31
  %37 = load ptr, ptr %6, align 4, !dbg !141
  call void @ck_fifo_spsc_enqueue(ptr noundef @queue, ptr noundef %37, ptr noundef null), !dbg !142
  ret ptr null, !dbg !143
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i32 noundef) #1

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #2

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @ck_fifo_spsc_enqueue(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !144 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !148, !DIExpression(), !149)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !150, !DIExpression(), !151)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !152, !DIExpression(), !153)
  %7 = load ptr, ptr %6, align 4, !dbg !154
  %8 = load ptr, ptr %5, align 4, !dbg !155
  %9 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %8, i32 0, i32 0, !dbg !156
  store ptr %7, ptr %9, align 4, !dbg !157
  %10 = load ptr, ptr %5, align 4, !dbg !158
  %11 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %10, i32 0, i32 1, !dbg !159
  store ptr null, ptr %11, align 4, !dbg !160
  call void @ck_pr_fence_store(), !dbg !161
  %12 = load ptr, ptr %4, align 4, !dbg !162
  %13 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %12, i32 0, i32 4, !dbg !162
  %14 = load ptr, ptr %13, align 4, !dbg !162
  %15 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %14, i32 0, i32 1, !dbg !162
  %16 = load ptr, ptr %5, align 4, !dbg !162
  call void @ck_pr_md_store_ptr(ptr noundef %15, ptr noundef %16), !dbg !162
  %17 = load ptr, ptr %5, align 4, !dbg !163
  %18 = load ptr, ptr %4, align 4, !dbg !164
  %19 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %18, i32 0, i32 4, !dbg !165
  store ptr %17, ptr %19, align 4, !dbg !166
  ret void, !dbg !167
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @consumer(ptr noundef %0) #0 !dbg !168 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i8, align 1
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !169, !DIExpression(), !170)
    #dbg_declare(ptr %3, !171, !DIExpression(), !172)
    #dbg_declare(ptr %4, !173, !DIExpression(), !175)
  store i32 0, ptr %4, align 4, !dbg !175
  br label %6, !dbg !176

6:                                                ; preds = %39, %1
  %7 = load i32, ptr %4, align 4, !dbg !177
  %8 = icmp slt i32 %7, 3, !dbg !179
  br i1 %8, label %9, label %42, !dbg !180

9:                                                ; preds = %6
    #dbg_declare(ptr %5, !181, !DIExpression(), !184)
  %10 = call zeroext i1 @ck_fifo_spsc_dequeue(ptr noundef @queue, ptr noundef %3), !dbg !185
  %11 = zext i1 %10 to i8, !dbg !184
  store i8 %11, ptr %5, align 1, !dbg !184
  %12 = load i8, ptr %5, align 1, !dbg !186
  %13 = trunc i8 %12 to i1, !dbg !186
  %14 = zext i1 %13 to i32, !dbg !186
  call void @__VERIFIER_assume(i32 noundef %14), !dbg !187
  %15 = load ptr, ptr %3, align 4, !dbg !188
  %16 = icmp ne ptr %15, null, !dbg !188
  br i1 %16, label %17, label %19, !dbg !188

17:                                               ; preds = %9
  br i1 true, label %18, label %19, !dbg !191

18:                                               ; preds = %17
  br label %20, !dbg !191

19:                                               ; preds = %17, %9
  call void @__assert_fail(ptr noundef @.str.1, ptr noundef @.str.2, i32 noundef 63, ptr noundef @__PRETTY_FUNCTION__.consumer) #9, !dbg !188
  unreachable, !dbg !188

20:                                               ; preds = %18
  %21 = load ptr, ptr %3, align 4, !dbg !192
  %22 = getelementptr inbounds %struct.point_s, ptr %21, i32 0, i32 0, !dbg !192
  %23 = load i32, ptr %22, align 4, !dbg !192
  %24 = load ptr, ptr %3, align 4, !dbg !192
  %25 = getelementptr inbounds %struct.point_s, ptr %24, i32 0, i32 1, !dbg !192
  %26 = load i32, ptr %25, align 4, !dbg !192
  %27 = icmp eq i32 %23, %26, !dbg !192
  br i1 %27, label %28, label %29, !dbg !195

28:                                               ; preds = %20
  br label %30, !dbg !195

29:                                               ; preds = %20
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.2, i32 noundef 64, ptr noundef @__PRETTY_FUNCTION__.consumer) #9, !dbg !192
  unreachable, !dbg !192

30:                                               ; preds = %28
  %31 = load ptr, ptr %3, align 4, !dbg !196
  %32 = getelementptr inbounds %struct.point_s, ptr %31, i32 0, i32 1, !dbg !196
  %33 = load i32, ptr %32, align 4, !dbg !196
  %34 = icmp eq i32 %33, 1, !dbg !196
  br i1 %34, label %35, label %36, !dbg !199

35:                                               ; preds = %30
  br label %37, !dbg !199

36:                                               ; preds = %30
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.2, i32 noundef 65, ptr noundef @__PRETTY_FUNCTION__.consumer) #9, !dbg !196
  unreachable, !dbg !196

37:                                               ; preds = %35
  %38 = load ptr, ptr %3, align 4, !dbg !200
  call void @free(ptr noundef %38) #8, !dbg !201
  br label %39, !dbg !202

39:                                               ; preds = %37
  %40 = load i32, ptr %4, align 4, !dbg !203
  %41 = add nsw i32 %40, 1, !dbg !203
  store i32 %41, ptr %4, align 4, !dbg !203
  br label %6, !dbg !204, !llvm.loop !205

42:                                               ; preds = %6
  ret ptr null, !dbg !207
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @ck_fifo_spsc_dequeue(ptr noundef %0, ptr noundef %1) #0 !dbg !208 {
  %3 = alloca i1, align 1
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !211, !DIExpression(), !212)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !213, !DIExpression(), !214)
    #dbg_declare(ptr %6, !215, !DIExpression(), !216)
  %7 = load ptr, ptr %4, align 4, !dbg !217
  %8 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %7, i32 0, i32 1, !dbg !217
  %9 = load ptr, ptr %8, align 4, !dbg !217
  %10 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %9, i32 0, i32 1, !dbg !217
  %11 = call ptr @ck_pr_md_load_ptr(ptr noundef %10), !dbg !217
  store ptr %11, ptr %6, align 4, !dbg !218
  %12 = load ptr, ptr %6, align 4, !dbg !219
  %13 = icmp eq ptr %12, null, !dbg !221
  br i1 %13, label %14, label %15, !dbg !222

14:                                               ; preds = %2
  store i1 false, ptr %3, align 1, !dbg !223
  br label %23, !dbg !223

15:                                               ; preds = %2
  %16 = load ptr, ptr %5, align 4, !dbg !224
  %17 = load ptr, ptr %6, align 4, !dbg !224
  %18 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %17, i32 0, i32 0, !dbg !224
  %19 = load ptr, ptr %18, align 4, !dbg !224
  call void @ck_pr_md_store_ptr(ptr noundef %16, ptr noundef %19), !dbg !224
  call void @ck_pr_fence_store(), !dbg !225
  %20 = load ptr, ptr %4, align 4, !dbg !226
  %21 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %20, i32 0, i32 1, !dbg !226
  %22 = load ptr, ptr %6, align 4, !dbg !226
  call void @ck_pr_md_store_ptr(ptr noundef %21, ptr noundef %22), !dbg !226
  store i1 true, ptr %3, align 1, !dbg !227
  br label %23, !dbg !227

23:                                               ; preds = %15, %14
  %24 = load i1, ptr %3, align 1, !dbg !228
  ret i1 %24, !dbg !228
}

declare void @__VERIFIER_assume(i32 noundef) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #5

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !229 {
  %1 = alloca i32, align 4
  %2 = alloca [2 x i32], align 4
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !232, !DIExpression(), !239)
    #dbg_declare(ptr %3, !240, !DIExpression(), !241)
  %6 = call noalias ptr @malloc(i32 noundef 8) #6, !dbg !242
  store ptr %6, ptr %3, align 4, !dbg !241
  %7 = load ptr, ptr %3, align 4, !dbg !243
  %8 = icmp eq ptr %7, null, !dbg !245
  br i1 %8, label %9, label %10, !dbg !246

9:                                                ; preds = %0
  call void @exit(i32 noundef 1) #7, !dbg !247
  unreachable, !dbg !247

10:                                               ; preds = %0
  %11 = load ptr, ptr %3, align 4, !dbg !249
  call void @ck_fifo_spsc_init(ptr noundef @queue, ptr noundef %11), !dbg !250
  %12 = getelementptr inbounds [2 x i32], ptr %2, i32 0, i32 0, !dbg !251
  %13 = call i32 @pthread_create(ptr noundef %12, ptr noundef null, ptr noundef @producer, ptr noundef null) #8, !dbg !253
  %14 = icmp ne i32 %13, 0, !dbg !254
  br i1 %14, label %19, label %15, !dbg !255

15:                                               ; preds = %10
  %16 = getelementptr inbounds [2 x i32], ptr %2, i32 0, i32 1, !dbg !256
  %17 = call i32 @pthread_create(ptr noundef %16, ptr noundef null, ptr noundef @consumer, ptr noundef null) #8, !dbg !257
  %18 = icmp ne i32 %17, 0, !dbg !258
  br i1 %18, label %19, label %20, !dbg !259

19:                                               ; preds = %15, %10
  call void @exit(i32 noundef 1) #7, !dbg !260
  unreachable, !dbg !260

20:                                               ; preds = %15
    #dbg_declare(ptr %4, !262, !DIExpression(), !264)
  store i32 0, ptr %4, align 4, !dbg !264
  br label %21, !dbg !265

21:                                               ; preds = %29, %20
  %22 = load i32, ptr %4, align 4, !dbg !266
  %23 = icmp slt i32 %22, 2, !dbg !268
  br i1 %23, label %24, label %32, !dbg !269

24:                                               ; preds = %21
  %25 = load i32, ptr %4, align 4, !dbg !270
  %26 = getelementptr inbounds [2 x i32], ptr %2, i32 0, i32 %25, !dbg !272
  %27 = load i32, ptr %26, align 4, !dbg !272
  %28 = call i32 @pthread_join(i32 noundef %27, ptr noundef null), !dbg !273
  br label %29, !dbg !274

29:                                               ; preds = %24
  %30 = load i32, ptr %4, align 4, !dbg !275
  %31 = add nsw i32 %30, 1, !dbg !275
  store i32 %31, ptr %4, align 4, !dbg !275
  br label %21, !dbg !276, !llvm.loop !277

32:                                               ; preds = %21
    #dbg_declare(ptr %5, !279, !DIExpression(), !280)
  call void @ck_fifo_spsc_deinit(ptr noundef @queue, ptr noundef %5), !dbg !281
  %33 = load ptr, ptr %5, align 4, !dbg !282
  call void @free(ptr noundef %33) #8, !dbg !283
  ret i32 0, !dbg !284
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_fifo_spsc_init(ptr noundef %0, ptr noundef %1) #0 !dbg !285 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !288, !DIExpression(), !289)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !290, !DIExpression(), !291)
  %5 = load ptr, ptr %3, align 4, !dbg !292
  %6 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %5, i32 0, i32 0, !dbg !292
  call void @ck_spinlock_fas_init(ptr noundef %6), !dbg !292
  %7 = load ptr, ptr %3, align 4, !dbg !293
  %8 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %7, i32 0, i32 3, !dbg !293
  call void @ck_spinlock_fas_init(ptr noundef %8), !dbg !293
  %9 = load ptr, ptr %4, align 4, !dbg !294
  %10 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %9, i32 0, i32 1, !dbg !295
  store ptr null, ptr %10, align 4, !dbg !296
  %11 = load ptr, ptr %4, align 4, !dbg !297
  %12 = load ptr, ptr %3, align 4, !dbg !298
  %13 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %12, i32 0, i32 6, !dbg !299
  store ptr %11, ptr %13, align 4, !dbg !300
  %14 = load ptr, ptr %3, align 4, !dbg !301
  %15 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %14, i32 0, i32 5, !dbg !302
  store ptr %11, ptr %15, align 4, !dbg !303
  %16 = load ptr, ptr %3, align 4, !dbg !304
  %17 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %16, i32 0, i32 4, !dbg !305
  store ptr %11, ptr %17, align 4, !dbg !306
  %18 = load ptr, ptr %3, align 4, !dbg !307
  %19 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %18, i32 0, i32 1, !dbg !308
  store ptr %11, ptr %19, align 4, !dbg !309
  ret void, !dbg !310
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

declare i32 @pthread_join(i32 noundef, ptr noundef) #4

; Function Attrs: noinline nounwind optnone
define internal void @ck_fifo_spsc_deinit(ptr noundef %0, ptr noundef %1) #0 !dbg !311 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !315, !DIExpression(), !316)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !317, !DIExpression(), !318)
  %5 = load ptr, ptr %3, align 4, !dbg !319
  %6 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %5, i32 0, i32 6, !dbg !320
  %7 = load ptr, ptr %6, align 4, !dbg !320
  %8 = load ptr, ptr %4, align 4, !dbg !321
  store ptr %7, ptr %8, align 4, !dbg !322
  %9 = load ptr, ptr %3, align 4, !dbg !323
  %10 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %9, i32 0, i32 4, !dbg !324
  store ptr null, ptr %10, align 4, !dbg !325
  %11 = load ptr, ptr %3, align 4, !dbg !326
  %12 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %11, i32 0, i32 1, !dbg !327
  store ptr null, ptr %12, align 4, !dbg !328
  ret void, !dbg !329
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_store() #0 !dbg !330 {
  call void @ck_pr_fence_strict_store(), !dbg !334
  ret void, !dbg !334
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_md_store_ptr(ptr noundef %0, ptr noundef %1) #0 !dbg !335 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !341, !DIExpression(), !342)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !343, !DIExpression(), !342)
  %5 = load ptr, ptr %3, align 4, !dbg !342
  %6 = load ptr, ptr %4, align 4, !dbg !342
  call void asm sideeffect "str $1, [$0]", "r,r,~{memory}"(ptr %5, ptr %6) #8, !dbg !342, !srcloc !344
  ret void, !dbg !342
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_strict_store() #0 !dbg !345 {
  call void asm sideeffect "dmb st", "r,~{memory}"(i32 0) #8, !dbg !346, !srcloc !347
  ret void, !dbg !346
}

; Function Attrs: noinline nounwind optnone
define internal ptr @ck_pr_md_load_ptr(ptr noundef %0) #0 !dbg !348 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !351, !DIExpression(), !352)
    #dbg_declare(ptr %3, !353, !DIExpression(), !352)
  store i32 0, ptr %3, align 4, !dbg !352
  %4 = load ptr, ptr %2, align 4, !dbg !352
  %5 = call i32 asm sideeffect "ldr $0, [$1];", "=r,r,~{memory}"(ptr %4) #8, !dbg !352, !srcloc !355
  store i32 %5, ptr %3, align 4, !dbg !352
  %6 = load i32, ptr %3, align 4, !dbg !352
  %7 = inttoptr i32 %6 to ptr, !dbg !352
  ret ptr %7, !dbg !352
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_spinlock_fas_init(ptr noundef %0) #0 !dbg !356 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !360, !DIExpression(), !361)
  %3 = load ptr, ptr %2, align 4, !dbg !362
  %4 = getelementptr inbounds %struct.ck_spinlock_fas, ptr %3, i32 0, i32 0, !dbg !363
  store i32 0, ptr %4, align 4, !dbg !364
  call void @ck_pr_barrier(), !dbg !365
  ret void, !dbg !366
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_barrier() #0 !dbg !367 {
  call void asm sideeffect "", "~{memory}"() #8, !dbg !369, !srcloc !370
  ret void, !dbg !371
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #5 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { noreturn nounwind }
attributes #8 = { nounwind }
attributes #9 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!65, !66, !67, !68, !69, !70, !71}
!llvm.ident = !{!72}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "queue", scope: !2, file: !3, line: 21, type: !46, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/spsc_queue.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "7bec67ad4368bbed4d80bc0489a6ba84")
!4 = !{!5, !6, !7}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 32)
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_fifo_spsc_entry", file: !9, line: 39, size: 64, elements: !10)
!9 = !DIFile(filename: "ck/include/ck_fifo.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "252298fd696ccc816ddf53f92a49d2df")
!10 = !{!11, !12}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !8, file: !9, line: 40, baseType: !5, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !8, file: !9, line: 41, baseType: !7, size: 32, offset: 32)
!13 = !{!14, !20, !25, !30, !36, !41, !0}
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 160, elements: !18)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!18 = !{!19}
!19 = !DISubrange(count: 20)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !22, isLocal: true, isDefinition: true)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 312, elements: !23)
!23 = !{!24}
!24 = !DISubrange(count: 39)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 216, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 27)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 184, elements: !34)
!33 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!34 = !{!35}
!35 = !DISubrange(count: 23)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !3, line: 64, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 168, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 21)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !3, line: 65, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 112, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 14)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_fifo_spsc_t", file: !9, line: 54, baseType: !47)
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_fifo_spsc", file: !9, line: 45, size: 640, elements: !48)
!48 = !{!49, !56, !57, !61, !62, !63, !64}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "m_head", scope: !47, file: !9, line: 46, baseType: !50, size: 32)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_fas_t", file: !51, line: 42, baseType: !52)
!51 = !DIFile(filename: "ck/include/spinlock/fas.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "999805093e3ea65ae15690fa7c76e04b")
!52 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_fas", file: !51, line: 39, size: 32, elements: !53)
!53 = !{!54}
!54 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !52, file: !51, line: 40, baseType: !55, size: 32)
!55 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !47, file: !9, line: 47, baseType: !7, size: 32, offset: 32)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !47, file: !9, line: 48, baseType: !58, size: 448, offset: 64)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 448, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 56)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "m_tail", scope: !47, file: !9, line: 49, baseType: !50, size: 32, offset: 512)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !47, file: !9, line: 50, baseType: !7, size: 32, offset: 544)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "head_snapshot", scope: !47, file: !9, line: 51, baseType: !7, size: 32, offset: 576)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "garbage", scope: !47, file: !9, line: 52, baseType: !7, size: 32, offset: 608)
!65 = !{i32 7, !"Dwarf Version", i32 5}
!66 = !{i32 2, !"Debug Info Version", i32 3}
!67 = !{i32 1, !"wchar_size", i32 4}
!68 = !{i32 1, !"min_enum_size", i32 4}
!69 = !{i32 8, !"PIC Level", i32 2}
!70 = !{i32 7, !"PIE Level", i32 2}
!71 = !{i32 7, !"frame-pointer", i32 2}
!72 = !{!"Debian clang version 19.1.7 (3+b1)"}
!73 = distinct !DISubprogram(name: "producer", scope: !3, file: !3, line: 23, type: !74, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !76)
!74 = !DISubroutineType(types: !75)
!75 = !{!5, !5}
!76 = !{}
!77 = !DILocalVariable(name: "arg", arg: 1, scope: !73, file: !3, line: 23, type: !5)
!78 = !DILocation(line: 23, column: 22, scope: !73)
!79 = !DILocalVariable(name: "i", scope: !80, file: !3, line: 25, type: !81)
!80 = distinct !DILexicalBlock(scope: !73, file: !3, line: 25, column: 5)
!81 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!82 = !DILocation(line: 25, column: 14, scope: !80)
!83 = !DILocation(line: 25, column: 10, scope: !80)
!84 = !DILocation(line: 25, column: 21, scope: !85)
!85 = distinct !DILexicalBlock(scope: !80, file: !3, line: 25, column: 5)
!86 = !DILocation(line: 25, column: 23, scope: !85)
!87 = !DILocation(line: 25, column: 5, scope: !80)
!88 = !DILocalVariable(name: "point", scope: !89, file: !3, line: 27, type: !90)
!89 = distinct !DILexicalBlock(scope: !85, file: !3, line: 26, column: 5)
!90 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !91, size: 32)
!91 = !DIDerivedType(tag: DW_TAG_typedef, name: "point_t", file: !3, line: 19, baseType: !92)
!92 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "point_s", file: !3, line: 15, size: 64, elements: !93)
!93 = !{!94, !95}
!94 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !92, file: !3, line: 17, baseType: !55, size: 32)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !92, file: !3, line: 18, baseType: !55, size: 32, offset: 32)
!96 = !DILocation(line: 27, column: 18, scope: !89)
!97 = !DILocation(line: 27, column: 26, scope: !89)
!98 = !DILocation(line: 28, column: 13, scope: !99)
!99 = distinct !DILexicalBlock(scope: !89, file: !3, line: 28, column: 13)
!100 = !DILocation(line: 28, column: 19, scope: !99)
!101 = !DILocation(line: 28, column: 13, scope: !89)
!102 = !DILocation(line: 30, column: 13, scope: !103)
!103 = distinct !DILexicalBlock(scope: !99, file: !3, line: 29, column: 9)
!104 = !DILocation(line: 33, column: 9, scope: !89)
!105 = !DILocation(line: 33, column: 16, scope: !89)
!106 = !DILocation(line: 33, column: 18, scope: !89)
!107 = !DILocation(line: 34, column: 9, scope: !89)
!108 = !DILocation(line: 34, column: 16, scope: !89)
!109 = !DILocation(line: 34, column: 18, scope: !89)
!110 = !DILocalVariable(name: "entry", scope: !89, file: !3, line: 36, type: !111)
!111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 32)
!112 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_fifo_spsc_entry_t", file: !9, line: 43, baseType: !8)
!113 = !DILocation(line: 36, column: 31, scope: !89)
!114 = !DILocation(line: 36, column: 39, scope: !89)
!115 = !DILocation(line: 37, column: 13, scope: !116)
!116 = distinct !DILexicalBlock(scope: !89, file: !3, line: 37, column: 13)
!117 = !DILocation(line: 37, column: 19, scope: !116)
!118 = !DILocation(line: 37, column: 13, scope: !89)
!119 = !DILocation(line: 39, column: 18, scope: !120)
!120 = distinct !DILexicalBlock(scope: !116, file: !3, line: 38, column: 9)
!121 = !DILocation(line: 39, column: 13, scope: !120)
!122 = !DILocation(line: 40, column: 13, scope: !120)
!123 = !DILocation(line: 43, column: 38, scope: !89)
!124 = !DILocation(line: 43, column: 45, scope: !89)
!125 = !DILocation(line: 43, column: 9, scope: !89)
!126 = !DILocation(line: 44, column: 5, scope: !89)
!127 = !DILocation(line: 25, column: 45, scope: !85)
!128 = !DILocation(line: 25, column: 5, scope: !85)
!129 = distinct !{!129, !87, !130, !131}
!130 = !DILocation(line: 44, column: 5, scope: !80)
!131 = !{!"llvm.loop.mustprogress"}
!132 = !DILocalVariable(name: "entry", scope: !73, file: !3, line: 46, type: !111)
!133 = !DILocation(line: 46, column: 27, scope: !73)
!134 = !DILocation(line: 46, column: 35, scope: !73)
!135 = !DILocation(line: 47, column: 9, scope: !136)
!136 = distinct !DILexicalBlock(scope: !73, file: !3, line: 47, column: 9)
!137 = !DILocation(line: 47, column: 15, scope: !136)
!138 = !DILocation(line: 47, column: 9, scope: !73)
!139 = !DILocation(line: 49, column: 9, scope: !140)
!140 = distinct !DILexicalBlock(scope: !136, file: !3, line: 48, column: 5)
!141 = !DILocation(line: 51, column: 34, scope: !73)
!142 = !DILocation(line: 51, column: 5, scope: !73)
!143 = !DILocation(line: 53, column: 5, scope: !73)
!144 = distinct !DISubprogram(name: "ck_fifo_spsc_enqueue", scope: !9, file: !9, line: 124, type: !145, scopeLine: 127, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !76)
!145 = !DISubroutineType(types: !146)
!146 = !{null, !147, !7, !5}
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 32)
!148 = !DILocalVariable(name: "fifo", arg: 1, scope: !144, file: !9, line: 124, type: !147)
!149 = !DILocation(line: 124, column: 43, scope: !144)
!150 = !DILocalVariable(name: "entry", arg: 2, scope: !144, file: !9, line: 125, type: !7)
!151 = !DILocation(line: 125, column: 35, scope: !144)
!152 = !DILocalVariable(name: "value", arg: 3, scope: !144, file: !9, line: 126, type: !5)
!153 = !DILocation(line: 126, column: 14, scope: !144)
!154 = !DILocation(line: 129, column: 17, scope: !144)
!155 = !DILocation(line: 129, column: 2, scope: !144)
!156 = !DILocation(line: 129, column: 9, scope: !144)
!157 = !DILocation(line: 129, column: 15, scope: !144)
!158 = !DILocation(line: 130, column: 2, scope: !144)
!159 = !DILocation(line: 130, column: 9, scope: !144)
!160 = !DILocation(line: 130, column: 14, scope: !144)
!161 = !DILocation(line: 133, column: 2, scope: !144)
!162 = !DILocation(line: 134, column: 2, scope: !144)
!163 = !DILocation(line: 135, column: 15, scope: !144)
!164 = !DILocation(line: 135, column: 2, scope: !144)
!165 = !DILocation(line: 135, column: 8, scope: !144)
!166 = !DILocation(line: 135, column: 13, scope: !144)
!167 = !DILocation(line: 136, column: 2, scope: !144)
!168 = distinct !DISubprogram(name: "consumer", scope: !3, file: !3, line: 55, type: !74, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !76)
!169 = !DILocalVariable(name: "arg", arg: 1, scope: !168, file: !3, line: 55, type: !5)
!170 = !DILocation(line: 55, column: 22, scope: !168)
!171 = !DILocalVariable(name: "point", scope: !168, file: !3, line: 57, type: !90)
!172 = !DILocation(line: 57, column: 14, scope: !168)
!173 = !DILocalVariable(name: "i", scope: !174, file: !3, line: 59, type: !81)
!174 = distinct !DILexicalBlock(scope: !168, file: !3, line: 59, column: 5)
!175 = !DILocation(line: 59, column: 14, scope: !174)
!176 = !DILocation(line: 59, column: 10, scope: !174)
!177 = !DILocation(line: 59, column: 21, scope: !178)
!178 = distinct !DILexicalBlock(scope: !174, file: !3, line: 59, column: 5)
!179 = !DILocation(line: 59, column: 23, scope: !178)
!180 = !DILocation(line: 59, column: 5, scope: !174)
!181 = !DILocalVariable(name: "res", scope: !182, file: !3, line: 61, type: !183)
!182 = distinct !DILexicalBlock(scope: !178, file: !3, line: 60, column: 5)
!183 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!184 = !DILocation(line: 61, column: 14, scope: !182)
!185 = !DILocation(line: 61, column: 20, scope: !182)
!186 = !DILocation(line: 62, column: 27, scope: !182)
!187 = !DILocation(line: 62, column: 9, scope: !182)
!188 = !DILocation(line: 63, column: 9, scope: !189)
!189 = distinct !DILexicalBlock(scope: !190, file: !3, line: 63, column: 9)
!190 = distinct !DILexicalBlock(scope: !182, file: !3, line: 63, column: 9)
!191 = !DILocation(line: 63, column: 9, scope: !190)
!192 = !DILocation(line: 64, column: 9, scope: !193)
!193 = distinct !DILexicalBlock(scope: !194, file: !3, line: 64, column: 9)
!194 = distinct !DILexicalBlock(scope: !182, file: !3, line: 64, column: 9)
!195 = !DILocation(line: 64, column: 9, scope: !194)
!196 = !DILocation(line: 65, column: 9, scope: !197)
!197 = distinct !DILexicalBlock(scope: !198, file: !3, line: 65, column: 9)
!198 = distinct !DILexicalBlock(scope: !182, file: !3, line: 65, column: 9)
!199 = !DILocation(line: 65, column: 9, scope: !198)
!200 = !DILocation(line: 67, column: 14, scope: !182)
!201 = !DILocation(line: 67, column: 9, scope: !182)
!202 = !DILocation(line: 68, column: 5, scope: !182)
!203 = !DILocation(line: 59, column: 45, scope: !178)
!204 = !DILocation(line: 59, column: 5, scope: !178)
!205 = distinct !{!205, !180, !206, !131}
!206 = !DILocation(line: 68, column: 5, scope: !174)
!207 = !DILocation(line: 70, column: 5, scope: !168)
!208 = distinct !DISubprogram(name: "ck_fifo_spsc_dequeue", scope: !9, file: !9, line: 140, type: !209, scopeLine: 141, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !76)
!209 = !DISubroutineType(types: !210)
!210 = !{!183, !147, !5}
!211 = !DILocalVariable(name: "fifo", arg: 1, scope: !208, file: !9, line: 140, type: !147)
!212 = !DILocation(line: 140, column: 43, scope: !208)
!213 = !DILocalVariable(name: "value", arg: 2, scope: !208, file: !9, line: 140, type: !5)
!214 = !DILocation(line: 140, column: 55, scope: !208)
!215 = !DILocalVariable(name: "entry", scope: !208, file: !9, line: 142, type: !7)
!216 = !DILocation(line: 142, column: 29, scope: !208)
!217 = !DILocation(line: 149, column: 10, scope: !208)
!218 = !DILocation(line: 149, column: 8, scope: !208)
!219 = !DILocation(line: 150, column: 6, scope: !220)
!220 = distinct !DILexicalBlock(scope: !208, file: !9, line: 150, column: 6)
!221 = !DILocation(line: 150, column: 12, scope: !220)
!222 = !DILocation(line: 150, column: 6, scope: !208)
!223 = !DILocation(line: 151, column: 3, scope: !220)
!224 = !DILocation(line: 154, column: 2, scope: !208)
!225 = !DILocation(line: 155, column: 2, scope: !208)
!226 = !DILocation(line: 156, column: 2, scope: !208)
!227 = !DILocation(line: 157, column: 2, scope: !208)
!228 = !DILocation(line: 158, column: 1, scope: !208)
!229 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 73, type: !230, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !76)
!230 = !DISubroutineType(types: !231)
!231 = !{!81}
!232 = !DILocalVariable(name: "threads", scope: !229, file: !3, line: 75, type: !233)
!233 = !DICompositeType(tag: DW_TAG_array_type, baseType: !234, size: 64, elements: !237)
!234 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !235, line: 27, baseType: !236)
!235 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!236 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!237 = !{!238}
!238 = !DISubrange(count: 2)
!239 = !DILocation(line: 75, column: 15, scope: !229)
!240 = !DILocalVariable(name: "initial_entry", scope: !229, file: !3, line: 77, type: !111)
!241 = !DILocation(line: 77, column: 27, scope: !229)
!242 = !DILocation(line: 77, column: 43, scope: !229)
!243 = !DILocation(line: 78, column: 9, scope: !244)
!244 = distinct !DILexicalBlock(scope: !229, file: !3, line: 78, column: 9)
!245 = !DILocation(line: 78, column: 23, scope: !244)
!246 = !DILocation(line: 78, column: 9, scope: !229)
!247 = !DILocation(line: 80, column: 9, scope: !248)
!248 = distinct !DILexicalBlock(scope: !244, file: !3, line: 79, column: 5)
!249 = !DILocation(line: 82, column: 31, scope: !229)
!250 = !DILocation(line: 82, column: 5, scope: !229)
!251 = !DILocation(line: 84, column: 25, scope: !252)
!252 = distinct !DILexicalBlock(scope: !229, file: !3, line: 84, column: 9)
!253 = !DILocation(line: 84, column: 9, scope: !252)
!254 = !DILocation(line: 84, column: 59, scope: !252)
!255 = !DILocation(line: 84, column: 64, scope: !252)
!256 = !DILocation(line: 85, column: 25, scope: !252)
!257 = !DILocation(line: 85, column: 9, scope: !252)
!258 = !DILocation(line: 85, column: 59, scope: !252)
!259 = !DILocation(line: 84, column: 9, scope: !229)
!260 = !DILocation(line: 87, column: 9, scope: !261)
!261 = distinct !DILexicalBlock(scope: !252, file: !3, line: 86, column: 5)
!262 = !DILocalVariable(name: "i", scope: !263, file: !3, line: 90, type: !81)
!263 = distinct !DILexicalBlock(scope: !229, file: !3, line: 90, column: 5)
!264 = !DILocation(line: 90, column: 14, scope: !263)
!265 = !DILocation(line: 90, column: 10, scope: !263)
!266 = !DILocation(line: 90, column: 21, scope: !267)
!267 = distinct !DILexicalBlock(scope: !263, file: !3, line: 90, column: 5)
!268 = !DILocation(line: 90, column: 23, scope: !267)
!269 = !DILocation(line: 90, column: 5, scope: !263)
!270 = !DILocation(line: 92, column: 30, scope: !271)
!271 = distinct !DILexicalBlock(scope: !267, file: !3, line: 91, column: 5)
!272 = !DILocation(line: 92, column: 22, scope: !271)
!273 = !DILocation(line: 92, column: 9, scope: !271)
!274 = !DILocation(line: 93, column: 5, scope: !271)
!275 = !DILocation(line: 90, column: 36, scope: !267)
!276 = !DILocation(line: 90, column: 5, scope: !267)
!277 = distinct !{!277, !269, !278, !131}
!278 = !DILocation(line: 93, column: 5, scope: !263)
!279 = !DILocalVariable(name: "garbage", scope: !229, file: !3, line: 95, type: !111)
!280 = !DILocation(line: 95, column: 27, scope: !229)
!281 = !DILocation(line: 96, column: 5, scope: !229)
!282 = !DILocation(line: 97, column: 10, scope: !229)
!283 = !DILocation(line: 97, column: 5, scope: !229)
!284 = !DILocation(line: 99, column: 5, scope: !229)
!285 = distinct !DISubprogram(name: "ck_fifo_spsc_init", scope: !9, file: !9, line: 103, type: !286, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !76)
!286 = !DISubroutineType(types: !287)
!287 = !{null, !147, !7}
!288 = !DILocalVariable(name: "fifo", arg: 1, scope: !285, file: !9, line: 103, type: !147)
!289 = !DILocation(line: 103, column: 40, scope: !285)
!290 = !DILocalVariable(name: "stub", arg: 2, scope: !285, file: !9, line: 103, type: !7)
!291 = !DILocation(line: 103, column: 73, scope: !285)
!292 = !DILocation(line: 106, column: 2, scope: !285)
!293 = !DILocation(line: 107, column: 2, scope: !285)
!294 = !DILocation(line: 109, column: 2, scope: !285)
!295 = !DILocation(line: 109, column: 8, scope: !285)
!296 = !DILocation(line: 109, column: 13, scope: !285)
!297 = !DILocation(line: 110, column: 66, scope: !285)
!298 = !DILocation(line: 110, column: 50, scope: !285)
!299 = !DILocation(line: 110, column: 56, scope: !285)
!300 = !DILocation(line: 110, column: 64, scope: !285)
!301 = !DILocation(line: 110, column: 28, scope: !285)
!302 = !DILocation(line: 110, column: 34, scope: !285)
!303 = !DILocation(line: 110, column: 48, scope: !285)
!304 = !DILocation(line: 110, column: 15, scope: !285)
!305 = !DILocation(line: 110, column: 21, scope: !285)
!306 = !DILocation(line: 110, column: 26, scope: !285)
!307 = !DILocation(line: 110, column: 2, scope: !285)
!308 = !DILocation(line: 110, column: 8, scope: !285)
!309 = !DILocation(line: 110, column: 13, scope: !285)
!310 = !DILocation(line: 111, column: 2, scope: !285)
!311 = distinct !DISubprogram(name: "ck_fifo_spsc_deinit", scope: !9, file: !9, line: 115, type: !312, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !76)
!312 = !DISubroutineType(types: !313)
!313 = !{null, !147, !314}
!314 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!315 = !DILocalVariable(name: "fifo", arg: 1, scope: !311, file: !9, line: 115, type: !147)
!316 = !DILocation(line: 115, column: 42, scope: !311)
!317 = !DILocalVariable(name: "garbage", arg: 2, scope: !311, file: !9, line: 115, type: !314)
!318 = !DILocation(line: 115, column: 76, scope: !311)
!319 = !DILocation(line: 118, column: 13, scope: !311)
!320 = !DILocation(line: 118, column: 19, scope: !311)
!321 = !DILocation(line: 118, column: 3, scope: !311)
!322 = !DILocation(line: 118, column: 11, scope: !311)
!323 = !DILocation(line: 119, column: 15, scope: !311)
!324 = !DILocation(line: 119, column: 21, scope: !311)
!325 = !DILocation(line: 119, column: 26, scope: !311)
!326 = !DILocation(line: 119, column: 2, scope: !311)
!327 = !DILocation(line: 119, column: 8, scope: !311)
!328 = !DILocation(line: 119, column: 13, scope: !311)
!329 = !DILocation(line: 120, column: 2, scope: !311)
!330 = distinct !DISubprogram(name: "ck_pr_fence_store", scope: !331, file: !331, line: 117, type: !332, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!331 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!332 = !DISubroutineType(types: !333)
!333 = !{null}
!334 = !DILocation(line: 117, column: 1, scope: !330)
!335 = distinct !DISubprogram(name: "ck_pr_md_store_ptr", scope: !336, file: !336, line: 169, type: !337, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !76)
!336 = !DIFile(filename: "ck/include/gcc/arm/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "f3f9fb174933d4f9d5af6678feea8d14")
!337 = !DISubroutineType(types: !338)
!338 = !{null, !5, !339}
!339 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !340, size: 32)
!340 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!341 = !DILocalVariable(name: "target", arg: 1, scope: !335, file: !336, line: 169, type: !5)
!342 = !DILocation(line: 169, column: 1, scope: !335)
!343 = !DILocalVariable(name: "v", arg: 2, scope: !335, file: !336, line: 169, type: !339)
!344 = !{i64 2147988153}
!345 = distinct !DISubprogram(name: "ck_pr_fence_strict_store", scope: !336, file: !336, line: 90, type: !332, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!346 = !DILocation(line: 90, column: 1, scope: !345)
!347 = !{i64 2147981933}
!348 = distinct !DISubprogram(name: "ck_pr_md_load_ptr", scope: !336, file: !336, line: 120, type: !349, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !76)
!349 = !DISubroutineType(types: !350)
!350 = !{!5, !339}
!351 = !DILocalVariable(name: "target", arg: 1, scope: !348, file: !336, line: 120, type: !339)
!352 = !DILocation(line: 120, column: 1, scope: !348)
!353 = !DILocalVariable(name: "r", scope: !348, file: !336, line: 120, type: !354)
!354 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!355 = !{i64 2147984545}
!356 = distinct !DISubprogram(name: "ck_spinlock_fas_init", scope: !51, file: !51, line: 47, type: !357, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !76)
!357 = !DISubroutineType(types: !358)
!358 = !{null, !359}
!359 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 32)
!360 = !DILocalVariable(name: "lock", arg: 1, scope: !356, file: !51, line: 47, type: !359)
!361 = !DILocation(line: 47, column: 46, scope: !356)
!362 = !DILocation(line: 50, column: 2, scope: !356)
!363 = !DILocation(line: 50, column: 8, scope: !356)
!364 = !DILocation(line: 50, column: 14, scope: !356)
!365 = !DILocation(line: 51, column: 2, scope: !356)
!366 = !DILocation(line: 52, column: 2, scope: !356)
!367 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !368, file: !368, line: 37, type: !332, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!368 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!369 = !DILocation(line: 40, column: 2, scope: !367)
!370 = !{i64 578602}
!371 = !DILocation(line: 41, column: 2, scope: !367)
