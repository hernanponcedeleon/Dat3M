; ModuleID = 'benchmarks/ck/spsc_queue.c'
source_filename = "benchmarks/ck/spsc_queue.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.ck_fifo_spsc = type { %struct.ck_spinlock_fas, ptr, [52 x i8], %struct.ck_spinlock_fas, ptr, ptr, ptr }
%struct.ck_spinlock_fas = type { i32 }
%struct.point_s = type { i32, i32 }
%struct.ck_fifo_spsc_entry = type { ptr, ptr }

@queue = dso_local global %struct.ck_fifo_spsc zeroinitializer, align 8, !dbg !0
@.str = private unnamed_addr constant [20 x i8] c"NULL point received\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [39 x i8] c"point != NULL && \22NULL point received\22\00", align 1, !dbg !23
@.str.2 = private unnamed_addr constant [27 x i8] c"benchmarks/ck/spsc_queue.c\00", align 1, !dbg !28
@__PRETTY_FUNCTION__.consumer = private unnamed_addr constant [23 x i8] c"void *consumer(void *)\00", align 1, !dbg !33
@.str.3 = private unnamed_addr constant [21 x i8] c"point->x == point->y\00", align 1, !dbg !39
@.str.4 = private unnamed_addr constant [14 x i8] c"point->y == 1\00", align 1, !dbg !44

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @producer(ptr noundef %0) #0 !dbg !76 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !80, !DIExpression(), !81)
    #dbg_declare(ptr %3, !82, !DIExpression(), !85)
  store i32 0, ptr %3, align 4, !dbg !85
  br label %7, !dbg !86

7:                                                ; preds = %28, %1
  %8 = load i32, ptr %3, align 4, !dbg !87
  %9 = icmp slt i32 %8, 3, !dbg !89
  br i1 %9, label %10, label %31, !dbg !90

10:                                               ; preds = %7
    #dbg_declare(ptr %4, !91, !DIExpression(), !99)
  %11 = call noalias ptr @malloc(i64 noundef 8) #6, !dbg !100
  store ptr %11, ptr %4, align 8, !dbg !99
  %12 = load ptr, ptr %4, align 8, !dbg !101
  %13 = icmp eq ptr %12, null, !dbg !103
  br i1 %13, label %14, label %15, !dbg !104

14:                                               ; preds = %10
  call void @exit(i32 noundef 1) #7, !dbg !105
  unreachable, !dbg !105

15:                                               ; preds = %10
  %16 = load ptr, ptr %4, align 8, !dbg !107
  %17 = getelementptr inbounds %struct.point_s, ptr %16, i32 0, i32 0, !dbg !108
  store i32 1, ptr %17, align 4, !dbg !109
  %18 = load ptr, ptr %4, align 8, !dbg !110
  %19 = getelementptr inbounds %struct.point_s, ptr %18, i32 0, i32 1, !dbg !111
  store i32 1, ptr %19, align 4, !dbg !112
    #dbg_declare(ptr %5, !113, !DIExpression(), !116)
  %20 = call noalias ptr @malloc(i64 noundef 16) #6, !dbg !117
  store ptr %20, ptr %5, align 8, !dbg !116
  %21 = load ptr, ptr %5, align 8, !dbg !118
  %22 = icmp eq ptr %21, null, !dbg !120
  br i1 %22, label %23, label %25, !dbg !121

23:                                               ; preds = %15
  %24 = load ptr, ptr %4, align 8, !dbg !122
  call void @free(ptr noundef %24) #8, !dbg !124
  call void @exit(i32 noundef 1) #7, !dbg !125
  unreachable, !dbg !125

25:                                               ; preds = %15
  %26 = load ptr, ptr %5, align 8, !dbg !126
  %27 = load ptr, ptr %4, align 8, !dbg !127
  call void @ck_fifo_spsc_enqueue(ptr noundef @queue, ptr noundef %26, ptr noundef %27), !dbg !128
  br label %28, !dbg !129

28:                                               ; preds = %25
  %29 = load i32, ptr %3, align 4, !dbg !130
  %30 = add nsw i32 %29, 1, !dbg !130
  store i32 %30, ptr %3, align 4, !dbg !130
  br label %7, !dbg !131, !llvm.loop !132

31:                                               ; preds = %7
    #dbg_declare(ptr %6, !135, !DIExpression(), !136)
  %32 = call noalias ptr @malloc(i64 noundef 16) #6, !dbg !137
  store ptr %32, ptr %6, align 8, !dbg !136
  %33 = load ptr, ptr %6, align 8, !dbg !138
  %34 = icmp eq ptr %33, null, !dbg !140
  br i1 %34, label %35, label %36, !dbg !141

35:                                               ; preds = %31
  call void @exit(i32 noundef 1) #7, !dbg !142
  unreachable, !dbg !142

36:                                               ; preds = %31
  %37 = load ptr, ptr %6, align 8, !dbg !144
  call void @ck_fifo_spsc_enqueue(ptr noundef @queue, ptr noundef %37, ptr noundef null), !dbg !145
  ret ptr null, !dbg !146
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #2

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_fifo_spsc_enqueue(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !147 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !151, !DIExpression(), !152)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !153, !DIExpression(), !154)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !155, !DIExpression(), !156)
  %7 = load ptr, ptr %6, align 8, !dbg !157
  %8 = load ptr, ptr %5, align 8, !dbg !158
  %9 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %8, i32 0, i32 0, !dbg !159
  store ptr %7, ptr %9, align 8, !dbg !160
  %10 = load ptr, ptr %5, align 8, !dbg !161
  %11 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %10, i32 0, i32 1, !dbg !162
  store ptr null, ptr %11, align 8, !dbg !163
  call void @ck_pr_fence_store(), !dbg !164
  %12 = load ptr, ptr %4, align 8, !dbg !165
  %13 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %12, i32 0, i32 4, !dbg !165
  %14 = load ptr, ptr %13, align 8, !dbg !165
  %15 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %14, i32 0, i32 1, !dbg !165
  %16 = load ptr, ptr %5, align 8, !dbg !165
  call void @ck_pr_md_store_ptr(ptr noundef %15, ptr noundef %16), !dbg !165
  %17 = load ptr, ptr %5, align 8, !dbg !166
  %18 = load ptr, ptr %4, align 8, !dbg !167
  %19 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %18, i32 0, i32 4, !dbg !168
  store ptr %17, ptr %19, align 8, !dbg !169
  ret void, !dbg !170
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @consumer(ptr noundef %0) #0 !dbg !171 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i8, align 1
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !172, !DIExpression(), !173)
    #dbg_declare(ptr %3, !174, !DIExpression(), !175)
    #dbg_declare(ptr %4, !176, !DIExpression(), !178)
  store i32 0, ptr %4, align 4, !dbg !178
  br label %6, !dbg !179

6:                                                ; preds = %39, %1
  %7 = load i32, ptr %4, align 4, !dbg !180
  %8 = icmp slt i32 %7, 3, !dbg !182
  br i1 %8, label %9, label %42, !dbg !183

9:                                                ; preds = %6
    #dbg_declare(ptr %5, !184, !DIExpression(), !187)
  %10 = call i1 @ck_fifo_spsc_dequeue(ptr noundef @queue, ptr noundef %3), !dbg !188
  %11 = zext i1 %10 to i8, !dbg !187
  store i8 %11, ptr %5, align 1, !dbg !187
  %12 = load i8, ptr %5, align 1, !dbg !189
  %13 = trunc i8 %12 to i1, !dbg !189
  %14 = zext i1 %13 to i32, !dbg !189
  call void @__VERIFIER_assume(i32 noundef %14), !dbg !190
  %15 = load ptr, ptr %3, align 8, !dbg !191
  %16 = icmp ne ptr %15, null, !dbg !191
  br i1 %16, label %17, label %19, !dbg !191

17:                                               ; preds = %9
  br i1 true, label %18, label %19, !dbg !194

18:                                               ; preds = %17
  br label %20, !dbg !194

19:                                               ; preds = %17, %9
  call void @__assert_fail(ptr noundef @.str.1, ptr noundef @.str.2, i32 noundef 63, ptr noundef @__PRETTY_FUNCTION__.consumer) #9, !dbg !191
  unreachable, !dbg !191

20:                                               ; preds = %18
  %21 = load ptr, ptr %3, align 8, !dbg !195
  %22 = getelementptr inbounds %struct.point_s, ptr %21, i32 0, i32 0, !dbg !195
  %23 = load i32, ptr %22, align 4, !dbg !195
  %24 = load ptr, ptr %3, align 8, !dbg !195
  %25 = getelementptr inbounds %struct.point_s, ptr %24, i32 0, i32 1, !dbg !195
  %26 = load i32, ptr %25, align 4, !dbg !195
  %27 = icmp eq i32 %23, %26, !dbg !195
  br i1 %27, label %28, label %29, !dbg !198

28:                                               ; preds = %20
  br label %30, !dbg !198

29:                                               ; preds = %20
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.2, i32 noundef 64, ptr noundef @__PRETTY_FUNCTION__.consumer) #9, !dbg !195
  unreachable, !dbg !195

30:                                               ; preds = %28
  %31 = load ptr, ptr %3, align 8, !dbg !199
  %32 = getelementptr inbounds %struct.point_s, ptr %31, i32 0, i32 1, !dbg !199
  %33 = load i32, ptr %32, align 4, !dbg !199
  %34 = icmp eq i32 %33, 1, !dbg !199
  br i1 %34, label %35, label %36, !dbg !202

35:                                               ; preds = %30
  br label %37, !dbg !202

36:                                               ; preds = %30
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.2, i32 noundef 65, ptr noundef @__PRETTY_FUNCTION__.consumer) #9, !dbg !199
  unreachable, !dbg !199

37:                                               ; preds = %35
  %38 = load ptr, ptr %3, align 8, !dbg !203
  call void @free(ptr noundef %38) #8, !dbg !204
  br label %39, !dbg !205

39:                                               ; preds = %37
  %40 = load i32, ptr %4, align 4, !dbg !206
  %41 = add nsw i32 %40, 1, !dbg !206
  store i32 %41, ptr %4, align 4, !dbg !206
  br label %6, !dbg !207, !llvm.loop !208

42:                                               ; preds = %6
  ret ptr null, !dbg !210
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @ck_fifo_spsc_dequeue(ptr noundef %0, ptr noundef %1) #0 !dbg !211 {
  %3 = alloca i1, align 1
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !214, !DIExpression(), !215)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !216, !DIExpression(), !217)
    #dbg_declare(ptr %6, !218, !DIExpression(), !219)
  %7 = load ptr, ptr %4, align 8, !dbg !220
  %8 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %7, i32 0, i32 1, !dbg !220
  %9 = load ptr, ptr %8, align 8, !dbg !220
  %10 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %9, i32 0, i32 1, !dbg !220
  %11 = call ptr @ck_pr_md_load_ptr(ptr noundef %10), !dbg !220
  store ptr %11, ptr %6, align 8, !dbg !221
  %12 = load ptr, ptr %6, align 8, !dbg !222
  %13 = icmp eq ptr %12, null, !dbg !224
  br i1 %13, label %14, label %15, !dbg !225

14:                                               ; preds = %2
  store i1 false, ptr %3, align 1, !dbg !226
  br label %23, !dbg !226

15:                                               ; preds = %2
  %16 = load ptr, ptr %5, align 8, !dbg !227
  %17 = load ptr, ptr %6, align 8, !dbg !227
  %18 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %17, i32 0, i32 0, !dbg !227
  %19 = load ptr, ptr %18, align 8, !dbg !227
  call void @ck_pr_md_store_ptr(ptr noundef %16, ptr noundef %19), !dbg !227
  call void @ck_pr_fence_store(), !dbg !228
  %20 = load ptr, ptr %4, align 8, !dbg !229
  %21 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %20, i32 0, i32 1, !dbg !229
  %22 = load ptr, ptr %6, align 8, !dbg !229
  call void @ck_pr_md_store_ptr(ptr noundef %21, ptr noundef %22), !dbg !229
  store i1 true, ptr %3, align 1, !dbg !230
  br label %23, !dbg !230

23:                                               ; preds = %15, %14
  %24 = load i1, ptr %3, align 1, !dbg !231
  ret i1 %24, !dbg !231
}

declare void @__VERIFIER_assume(i32 noundef) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !232 {
  %1 = alloca i32, align 4
  %2 = alloca [2 x i64], align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !235, !DIExpression(), !242)
    #dbg_declare(ptr %3, !243, !DIExpression(), !244)
  %6 = call noalias ptr @malloc(i64 noundef 16) #6, !dbg !245
  store ptr %6, ptr %3, align 8, !dbg !244
  %7 = load ptr, ptr %3, align 8, !dbg !246
  %8 = icmp eq ptr %7, null, !dbg !248
  br i1 %8, label %9, label %10, !dbg !249

9:                                                ; preds = %0
  call void @exit(i32 noundef 1) #7, !dbg !250
  unreachable, !dbg !250

10:                                               ; preds = %0
  %11 = load ptr, ptr %3, align 8, !dbg !252
  call void @ck_fifo_spsc_init(ptr noundef @queue, ptr noundef %11), !dbg !253
  %12 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 0, !dbg !254
  %13 = call i32 @pthread_create(ptr noundef %12, ptr noundef null, ptr noundef @producer, ptr noundef null) #8, !dbg !256
  %14 = icmp ne i32 %13, 0, !dbg !257
  br i1 %14, label %19, label %15, !dbg !258

15:                                               ; preds = %10
  %16 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 1, !dbg !259
  %17 = call i32 @pthread_create(ptr noundef %16, ptr noundef null, ptr noundef @consumer, ptr noundef null) #8, !dbg !260
  %18 = icmp ne i32 %17, 0, !dbg !261
  br i1 %18, label %19, label %20, !dbg !262

19:                                               ; preds = %15, %10
  call void @exit(i32 noundef 1) #7, !dbg !263
  unreachable, !dbg !263

20:                                               ; preds = %15
    #dbg_declare(ptr %4, !265, !DIExpression(), !267)
  store i32 0, ptr %4, align 4, !dbg !267
  br label %21, !dbg !268

21:                                               ; preds = %30, %20
  %22 = load i32, ptr %4, align 4, !dbg !269
  %23 = icmp slt i32 %22, 2, !dbg !271
  br i1 %23, label %24, label %33, !dbg !272

24:                                               ; preds = %21
  %25 = load i32, ptr %4, align 4, !dbg !273
  %26 = sext i32 %25 to i64, !dbg !275
  %27 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 %26, !dbg !275
  %28 = load i64, ptr %27, align 8, !dbg !275
  %29 = call i32 @pthread_join(i64 noundef %28, ptr noundef null), !dbg !276
  br label %30, !dbg !277

30:                                               ; preds = %24
  %31 = load i32, ptr %4, align 4, !dbg !278
  %32 = add nsw i32 %31, 1, !dbg !278
  store i32 %32, ptr %4, align 4, !dbg !278
  br label %21, !dbg !279, !llvm.loop !280

33:                                               ; preds = %21
    #dbg_declare(ptr %5, !282, !DIExpression(), !283)
  call void @ck_fifo_spsc_deinit(ptr noundef @queue, ptr noundef %5), !dbg !284
  %34 = load ptr, ptr %5, align 8, !dbg !285
  call void @free(ptr noundef %34) #8, !dbg !286
  ret i32 0, !dbg !287
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_fifo_spsc_init(ptr noundef %0, ptr noundef %1) #0 !dbg !288 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !291, !DIExpression(), !292)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !293, !DIExpression(), !294)
  %5 = load ptr, ptr %3, align 8, !dbg !295
  %6 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %5, i32 0, i32 0, !dbg !295
  call void @ck_spinlock_fas_init(ptr noundef %6), !dbg !295
  %7 = load ptr, ptr %3, align 8, !dbg !296
  %8 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %7, i32 0, i32 3, !dbg !296
  call void @ck_spinlock_fas_init(ptr noundef %8), !dbg !296
  %9 = load ptr, ptr %4, align 8, !dbg !297
  %10 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %9, i32 0, i32 1, !dbg !298
  store ptr null, ptr %10, align 8, !dbg !299
  %11 = load ptr, ptr %4, align 8, !dbg !300
  %12 = load ptr, ptr %3, align 8, !dbg !301
  %13 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %12, i32 0, i32 6, !dbg !302
  store ptr %11, ptr %13, align 8, !dbg !303
  %14 = load ptr, ptr %3, align 8, !dbg !304
  %15 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %14, i32 0, i32 5, !dbg !305
  store ptr %11, ptr %15, align 8, !dbg !306
  %16 = load ptr, ptr %3, align 8, !dbg !307
  %17 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %16, i32 0, i32 4, !dbg !308
  store ptr %11, ptr %17, align 8, !dbg !309
  %18 = load ptr, ptr %3, align 8, !dbg !310
  %19 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %18, i32 0, i32 1, !dbg !311
  store ptr %11, ptr %19, align 8, !dbg !312
  ret void, !dbg !313
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

declare i32 @pthread_join(i64 noundef, ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_fifo_spsc_deinit(ptr noundef %0, ptr noundef %1) #0 !dbg !314 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !318, !DIExpression(), !319)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !320, !DIExpression(), !321)
  %5 = load ptr, ptr %3, align 8, !dbg !322
  %6 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %5, i32 0, i32 6, !dbg !323
  %7 = load ptr, ptr %6, align 8, !dbg !323
  %8 = load ptr, ptr %4, align 8, !dbg !324
  store ptr %7, ptr %8, align 8, !dbg !325
  %9 = load ptr, ptr %3, align 8, !dbg !326
  %10 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %9, i32 0, i32 4, !dbg !327
  store ptr null, ptr %10, align 8, !dbg !328
  %11 = load ptr, ptr %3, align 8, !dbg !329
  %12 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %11, i32 0, i32 1, !dbg !330
  store ptr null, ptr %12, align 8, !dbg !331
  ret void, !dbg !332
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_store() #0 !dbg !333 {
  call void @ck_pr_fence_strict_store(), !dbg !337
  ret void, !dbg !337
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_ptr(ptr noundef %0, ptr noundef %1) #0 !dbg !338 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !342, !DIExpression(), !343)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !344, !DIExpression(), !343)
  %5 = load ptr, ptr %3, align 8, !dbg !343
  %6 = load ptr, ptr %3, align 8, !dbg !343
  %7 = load ptr, ptr %4, align 8, !dbg !343
  call void asm sideeffect "str $2, [$1]", "=*m,r,r,~{memory}"(ptr elementtype(ptr) %5, ptr %6, ptr %7) #8, !dbg !343, !srcloc !345
  ret void, !dbg !343
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_store() #0 !dbg !346 {
  call void asm sideeffect "dmb ishst", "r,~{memory}"(i32 0) #8, !dbg !347, !srcloc !348
  ret void, !dbg !347
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_pr_md_load_ptr(ptr noundef %0) #0 !dbg !349 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !352, !DIExpression(), !353)
    #dbg_declare(ptr %3, !354, !DIExpression(), !353)
  store i64 0, ptr %3, align 8, !dbg !353
  %4 = load ptr, ptr %2, align 8, !dbg !353
  %5 = call i64 asm sideeffect "ldr $0, [$1]\0A", "=r,r,~{memory}"(ptr %4) #8, !dbg !353, !srcloc !356
  store i64 %5, ptr %3, align 8, !dbg !353
  %6 = load i64, ptr %3, align 8, !dbg !353
  %7 = inttoptr i64 %6 to ptr, !dbg !353
  ret ptr %7, !dbg !353
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_fas_init(ptr noundef %0) #0 !dbg !357 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !361, !DIExpression(), !362)
  %3 = load ptr, ptr %2, align 8, !dbg !363
  %4 = getelementptr inbounds %struct.ck_spinlock_fas, ptr %3, i32 0, i32 0, !dbg !364
  store i32 0, ptr %4, align 4, !dbg !365
  call void @ck_pr_barrier(), !dbg !366
  ret void, !dbg !367
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_barrier() #0 !dbg !368 {
  call void asm sideeffect "", "~{memory}"() #8, !dbg !370, !srcloc !371
  ret void, !dbg !372
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind allocsize(0) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #5 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { noreturn nounwind }
attributes #8 = { nounwind }
attributes #9 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!68, !69, !70, !71, !72, !73, !74}
!llvm.ident = !{!75}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "queue", scope: !2, file: !3, line: 21, type: !49, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/spsc_queue.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "7bec67ad4368bbed4d80bc0489a6ba84")
!4 = !{!5, !6, !7, !10}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!9 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!11 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_fifo_spsc_entry", file: !12, line: 39, size: 128, elements: !13)
!12 = !DIFile(filename: "ck/include/ck_fifo.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "252298fd696ccc816ddf53f92a49d2df")
!13 = !{!14, !15}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !11, file: !12, line: 40, baseType: !5, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !11, file: !12, line: 41, baseType: !10, size: 64, offset: 64)
!16 = !{!17, !23, !28, !33, !39, !44, !0}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 160, elements: !21)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!21 = !{!22}
!22 = !DISubrange(count: 20)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !25, isLocal: true, isDefinition: true)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 312, elements: !26)
!26 = !{!27}
!27 = !DISubrange(count: 39)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !30, isLocal: true, isDefinition: true)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 216, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 27)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !35, isLocal: true, isDefinition: true)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 184, elements: !37)
!36 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !20)
!37 = !{!38}
!38 = !DISubrange(count: 23)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(scope: null, file: !3, line: 64, type: !41, isLocal: true, isDefinition: true)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 168, elements: !42)
!42 = !{!43}
!43 = !DISubrange(count: 21)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(scope: null, file: !3, line: 65, type: !46, isLocal: true, isDefinition: true)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 112, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 14)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_fifo_spsc_t", file: !12, line: 54, baseType: !50)
!50 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_fifo_spsc", file: !12, line: 45, size: 768, elements: !51)
!51 = !{!52, !59, !60, !64, !65, !66, !67}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "m_head", scope: !50, file: !12, line: 46, baseType: !53, size: 32)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_fas_t", file: !54, line: 42, baseType: !55)
!54 = !DIFile(filename: "ck/include/spinlock/fas.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "999805093e3ea65ae15690fa7c76e04b")
!55 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_fas", file: !54, line: 39, size: 32, elements: !56)
!56 = !{!57}
!57 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !55, file: !54, line: 40, baseType: !58, size: 32)
!58 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !50, file: !12, line: 47, baseType: !10, size: 64, offset: 64)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !50, file: !12, line: 48, baseType: !61, size: 416, offset: 128)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 416, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 52)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "m_tail", scope: !50, file: !12, line: 49, baseType: !53, size: 32, offset: 544)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !50, file: !12, line: 50, baseType: !10, size: 64, offset: 576)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "head_snapshot", scope: !50, file: !12, line: 51, baseType: !10, size: 64, offset: 640)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "garbage", scope: !50, file: !12, line: 52, baseType: !10, size: 64, offset: 704)
!68 = !{i32 7, !"Dwarf Version", i32 5}
!69 = !{i32 2, !"Debug Info Version", i32 3}
!70 = !{i32 1, !"wchar_size", i32 4}
!71 = !{i32 8, !"PIC Level", i32 2}
!72 = !{i32 7, !"PIE Level", i32 2}
!73 = !{i32 7, !"uwtable", i32 2}
!74 = !{i32 7, !"frame-pointer", i32 1}
!75 = !{!"Debian clang version 19.1.7 (3+b1)"}
!76 = distinct !DISubprogram(name: "producer", scope: !3, file: !3, line: 23, type: !77, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !79)
!77 = !DISubroutineType(types: !78)
!78 = !{!5, !5}
!79 = !{}
!80 = !DILocalVariable(name: "arg", arg: 1, scope: !76, file: !3, line: 23, type: !5)
!81 = !DILocation(line: 23, column: 22, scope: !76)
!82 = !DILocalVariable(name: "i", scope: !83, file: !3, line: 25, type: !84)
!83 = distinct !DILexicalBlock(scope: !76, file: !3, line: 25, column: 5)
!84 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!85 = !DILocation(line: 25, column: 14, scope: !83)
!86 = !DILocation(line: 25, column: 10, scope: !83)
!87 = !DILocation(line: 25, column: 21, scope: !88)
!88 = distinct !DILexicalBlock(scope: !83, file: !3, line: 25, column: 5)
!89 = !DILocation(line: 25, column: 23, scope: !88)
!90 = !DILocation(line: 25, column: 5, scope: !83)
!91 = !DILocalVariable(name: "point", scope: !92, file: !3, line: 27, type: !93)
!92 = distinct !DILexicalBlock(scope: !88, file: !3, line: 26, column: 5)
!93 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 64)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "point_t", file: !3, line: 19, baseType: !95)
!95 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "point_s", file: !3, line: 15, size: 64, elements: !96)
!96 = !{!97, !98}
!97 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !95, file: !3, line: 17, baseType: !58, size: 32)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !95, file: !3, line: 18, baseType: !58, size: 32, offset: 32)
!99 = !DILocation(line: 27, column: 18, scope: !92)
!100 = !DILocation(line: 27, column: 26, scope: !92)
!101 = !DILocation(line: 28, column: 13, scope: !102)
!102 = distinct !DILexicalBlock(scope: !92, file: !3, line: 28, column: 13)
!103 = !DILocation(line: 28, column: 19, scope: !102)
!104 = !DILocation(line: 28, column: 13, scope: !92)
!105 = !DILocation(line: 30, column: 13, scope: !106)
!106 = distinct !DILexicalBlock(scope: !102, file: !3, line: 29, column: 9)
!107 = !DILocation(line: 33, column: 9, scope: !92)
!108 = !DILocation(line: 33, column: 16, scope: !92)
!109 = !DILocation(line: 33, column: 18, scope: !92)
!110 = !DILocation(line: 34, column: 9, scope: !92)
!111 = !DILocation(line: 34, column: 16, scope: !92)
!112 = !DILocation(line: 34, column: 18, scope: !92)
!113 = !DILocalVariable(name: "entry", scope: !92, file: !3, line: 36, type: !114)
!114 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !115, size: 64)
!115 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_fifo_spsc_entry_t", file: !12, line: 43, baseType: !11)
!116 = !DILocation(line: 36, column: 31, scope: !92)
!117 = !DILocation(line: 36, column: 39, scope: !92)
!118 = !DILocation(line: 37, column: 13, scope: !119)
!119 = distinct !DILexicalBlock(scope: !92, file: !3, line: 37, column: 13)
!120 = !DILocation(line: 37, column: 19, scope: !119)
!121 = !DILocation(line: 37, column: 13, scope: !92)
!122 = !DILocation(line: 39, column: 18, scope: !123)
!123 = distinct !DILexicalBlock(scope: !119, file: !3, line: 38, column: 9)
!124 = !DILocation(line: 39, column: 13, scope: !123)
!125 = !DILocation(line: 40, column: 13, scope: !123)
!126 = !DILocation(line: 43, column: 38, scope: !92)
!127 = !DILocation(line: 43, column: 45, scope: !92)
!128 = !DILocation(line: 43, column: 9, scope: !92)
!129 = !DILocation(line: 44, column: 5, scope: !92)
!130 = !DILocation(line: 25, column: 45, scope: !88)
!131 = !DILocation(line: 25, column: 5, scope: !88)
!132 = distinct !{!132, !90, !133, !134}
!133 = !DILocation(line: 44, column: 5, scope: !83)
!134 = !{!"llvm.loop.mustprogress"}
!135 = !DILocalVariable(name: "entry", scope: !76, file: !3, line: 46, type: !114)
!136 = !DILocation(line: 46, column: 27, scope: !76)
!137 = !DILocation(line: 46, column: 35, scope: !76)
!138 = !DILocation(line: 47, column: 9, scope: !139)
!139 = distinct !DILexicalBlock(scope: !76, file: !3, line: 47, column: 9)
!140 = !DILocation(line: 47, column: 15, scope: !139)
!141 = !DILocation(line: 47, column: 9, scope: !76)
!142 = !DILocation(line: 49, column: 9, scope: !143)
!143 = distinct !DILexicalBlock(scope: !139, file: !3, line: 48, column: 5)
!144 = !DILocation(line: 51, column: 34, scope: !76)
!145 = !DILocation(line: 51, column: 5, scope: !76)
!146 = !DILocation(line: 53, column: 5, scope: !76)
!147 = distinct !DISubprogram(name: "ck_fifo_spsc_enqueue", scope: !12, file: !12, line: 124, type: !148, scopeLine: 127, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !79)
!148 = !DISubroutineType(types: !149)
!149 = !{null, !150, !10, !5}
!150 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 64)
!151 = !DILocalVariable(name: "fifo", arg: 1, scope: !147, file: !12, line: 124, type: !150)
!152 = !DILocation(line: 124, column: 43, scope: !147)
!153 = !DILocalVariable(name: "entry", arg: 2, scope: !147, file: !12, line: 125, type: !10)
!154 = !DILocation(line: 125, column: 35, scope: !147)
!155 = !DILocalVariable(name: "value", arg: 3, scope: !147, file: !12, line: 126, type: !5)
!156 = !DILocation(line: 126, column: 14, scope: !147)
!157 = !DILocation(line: 129, column: 17, scope: !147)
!158 = !DILocation(line: 129, column: 2, scope: !147)
!159 = !DILocation(line: 129, column: 9, scope: !147)
!160 = !DILocation(line: 129, column: 15, scope: !147)
!161 = !DILocation(line: 130, column: 2, scope: !147)
!162 = !DILocation(line: 130, column: 9, scope: !147)
!163 = !DILocation(line: 130, column: 14, scope: !147)
!164 = !DILocation(line: 133, column: 2, scope: !147)
!165 = !DILocation(line: 134, column: 2, scope: !147)
!166 = !DILocation(line: 135, column: 15, scope: !147)
!167 = !DILocation(line: 135, column: 2, scope: !147)
!168 = !DILocation(line: 135, column: 8, scope: !147)
!169 = !DILocation(line: 135, column: 13, scope: !147)
!170 = !DILocation(line: 136, column: 2, scope: !147)
!171 = distinct !DISubprogram(name: "consumer", scope: !3, file: !3, line: 55, type: !77, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !79)
!172 = !DILocalVariable(name: "arg", arg: 1, scope: !171, file: !3, line: 55, type: !5)
!173 = !DILocation(line: 55, column: 22, scope: !171)
!174 = !DILocalVariable(name: "point", scope: !171, file: !3, line: 57, type: !93)
!175 = !DILocation(line: 57, column: 14, scope: !171)
!176 = !DILocalVariable(name: "i", scope: !177, file: !3, line: 59, type: !84)
!177 = distinct !DILexicalBlock(scope: !171, file: !3, line: 59, column: 5)
!178 = !DILocation(line: 59, column: 14, scope: !177)
!179 = !DILocation(line: 59, column: 10, scope: !177)
!180 = !DILocation(line: 59, column: 21, scope: !181)
!181 = distinct !DILexicalBlock(scope: !177, file: !3, line: 59, column: 5)
!182 = !DILocation(line: 59, column: 23, scope: !181)
!183 = !DILocation(line: 59, column: 5, scope: !177)
!184 = !DILocalVariable(name: "res", scope: !185, file: !3, line: 61, type: !186)
!185 = distinct !DILexicalBlock(scope: !181, file: !3, line: 60, column: 5)
!186 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!187 = !DILocation(line: 61, column: 14, scope: !185)
!188 = !DILocation(line: 61, column: 20, scope: !185)
!189 = !DILocation(line: 62, column: 27, scope: !185)
!190 = !DILocation(line: 62, column: 9, scope: !185)
!191 = !DILocation(line: 63, column: 9, scope: !192)
!192 = distinct !DILexicalBlock(scope: !193, file: !3, line: 63, column: 9)
!193 = distinct !DILexicalBlock(scope: !185, file: !3, line: 63, column: 9)
!194 = !DILocation(line: 63, column: 9, scope: !193)
!195 = !DILocation(line: 64, column: 9, scope: !196)
!196 = distinct !DILexicalBlock(scope: !197, file: !3, line: 64, column: 9)
!197 = distinct !DILexicalBlock(scope: !185, file: !3, line: 64, column: 9)
!198 = !DILocation(line: 64, column: 9, scope: !197)
!199 = !DILocation(line: 65, column: 9, scope: !200)
!200 = distinct !DILexicalBlock(scope: !201, file: !3, line: 65, column: 9)
!201 = distinct !DILexicalBlock(scope: !185, file: !3, line: 65, column: 9)
!202 = !DILocation(line: 65, column: 9, scope: !201)
!203 = !DILocation(line: 67, column: 14, scope: !185)
!204 = !DILocation(line: 67, column: 9, scope: !185)
!205 = !DILocation(line: 68, column: 5, scope: !185)
!206 = !DILocation(line: 59, column: 45, scope: !181)
!207 = !DILocation(line: 59, column: 5, scope: !181)
!208 = distinct !{!208, !183, !209, !134}
!209 = !DILocation(line: 68, column: 5, scope: !177)
!210 = !DILocation(line: 70, column: 5, scope: !171)
!211 = distinct !DISubprogram(name: "ck_fifo_spsc_dequeue", scope: !12, file: !12, line: 140, type: !212, scopeLine: 141, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !79)
!212 = !DISubroutineType(types: !213)
!213 = !{!186, !150, !5}
!214 = !DILocalVariable(name: "fifo", arg: 1, scope: !211, file: !12, line: 140, type: !150)
!215 = !DILocation(line: 140, column: 43, scope: !211)
!216 = !DILocalVariable(name: "value", arg: 2, scope: !211, file: !12, line: 140, type: !5)
!217 = !DILocation(line: 140, column: 55, scope: !211)
!218 = !DILocalVariable(name: "entry", scope: !211, file: !12, line: 142, type: !10)
!219 = !DILocation(line: 142, column: 29, scope: !211)
!220 = !DILocation(line: 149, column: 10, scope: !211)
!221 = !DILocation(line: 149, column: 8, scope: !211)
!222 = !DILocation(line: 150, column: 6, scope: !223)
!223 = distinct !DILexicalBlock(scope: !211, file: !12, line: 150, column: 6)
!224 = !DILocation(line: 150, column: 12, scope: !223)
!225 = !DILocation(line: 150, column: 6, scope: !211)
!226 = !DILocation(line: 151, column: 3, scope: !223)
!227 = !DILocation(line: 154, column: 2, scope: !211)
!228 = !DILocation(line: 155, column: 2, scope: !211)
!229 = !DILocation(line: 156, column: 2, scope: !211)
!230 = !DILocation(line: 157, column: 2, scope: !211)
!231 = !DILocation(line: 158, column: 1, scope: !211)
!232 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 73, type: !233, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !79)
!233 = !DISubroutineType(types: !234)
!234 = !{!84}
!235 = !DILocalVariable(name: "threads", scope: !232, file: !3, line: 75, type: !236)
!236 = !DICompositeType(tag: DW_TAG_array_type, baseType: !237, size: 128, elements: !240)
!237 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !238, line: 27, baseType: !239)
!238 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!239 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!240 = !{!241}
!241 = !DISubrange(count: 2)
!242 = !DILocation(line: 75, column: 15, scope: !232)
!243 = !DILocalVariable(name: "initial_entry", scope: !232, file: !3, line: 77, type: !114)
!244 = !DILocation(line: 77, column: 27, scope: !232)
!245 = !DILocation(line: 77, column: 43, scope: !232)
!246 = !DILocation(line: 78, column: 9, scope: !247)
!247 = distinct !DILexicalBlock(scope: !232, file: !3, line: 78, column: 9)
!248 = !DILocation(line: 78, column: 23, scope: !247)
!249 = !DILocation(line: 78, column: 9, scope: !232)
!250 = !DILocation(line: 80, column: 9, scope: !251)
!251 = distinct !DILexicalBlock(scope: !247, file: !3, line: 79, column: 5)
!252 = !DILocation(line: 82, column: 31, scope: !232)
!253 = !DILocation(line: 82, column: 5, scope: !232)
!254 = !DILocation(line: 84, column: 25, scope: !255)
!255 = distinct !DILexicalBlock(scope: !232, file: !3, line: 84, column: 9)
!256 = !DILocation(line: 84, column: 9, scope: !255)
!257 = !DILocation(line: 84, column: 59, scope: !255)
!258 = !DILocation(line: 84, column: 64, scope: !255)
!259 = !DILocation(line: 85, column: 25, scope: !255)
!260 = !DILocation(line: 85, column: 9, scope: !255)
!261 = !DILocation(line: 85, column: 59, scope: !255)
!262 = !DILocation(line: 84, column: 9, scope: !232)
!263 = !DILocation(line: 87, column: 9, scope: !264)
!264 = distinct !DILexicalBlock(scope: !255, file: !3, line: 86, column: 5)
!265 = !DILocalVariable(name: "i", scope: !266, file: !3, line: 90, type: !84)
!266 = distinct !DILexicalBlock(scope: !232, file: !3, line: 90, column: 5)
!267 = !DILocation(line: 90, column: 14, scope: !266)
!268 = !DILocation(line: 90, column: 10, scope: !266)
!269 = !DILocation(line: 90, column: 21, scope: !270)
!270 = distinct !DILexicalBlock(scope: !266, file: !3, line: 90, column: 5)
!271 = !DILocation(line: 90, column: 23, scope: !270)
!272 = !DILocation(line: 90, column: 5, scope: !266)
!273 = !DILocation(line: 92, column: 30, scope: !274)
!274 = distinct !DILexicalBlock(scope: !270, file: !3, line: 91, column: 5)
!275 = !DILocation(line: 92, column: 22, scope: !274)
!276 = !DILocation(line: 92, column: 9, scope: !274)
!277 = !DILocation(line: 93, column: 5, scope: !274)
!278 = !DILocation(line: 90, column: 36, scope: !270)
!279 = !DILocation(line: 90, column: 5, scope: !270)
!280 = distinct !{!280, !272, !281, !134}
!281 = !DILocation(line: 93, column: 5, scope: !266)
!282 = !DILocalVariable(name: "garbage", scope: !232, file: !3, line: 95, type: !114)
!283 = !DILocation(line: 95, column: 27, scope: !232)
!284 = !DILocation(line: 96, column: 5, scope: !232)
!285 = !DILocation(line: 97, column: 10, scope: !232)
!286 = !DILocation(line: 97, column: 5, scope: !232)
!287 = !DILocation(line: 99, column: 5, scope: !232)
!288 = distinct !DISubprogram(name: "ck_fifo_spsc_init", scope: !12, file: !12, line: 103, type: !289, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !79)
!289 = !DISubroutineType(types: !290)
!290 = !{null, !150, !10}
!291 = !DILocalVariable(name: "fifo", arg: 1, scope: !288, file: !12, line: 103, type: !150)
!292 = !DILocation(line: 103, column: 40, scope: !288)
!293 = !DILocalVariable(name: "stub", arg: 2, scope: !288, file: !12, line: 103, type: !10)
!294 = !DILocation(line: 103, column: 73, scope: !288)
!295 = !DILocation(line: 106, column: 2, scope: !288)
!296 = !DILocation(line: 107, column: 2, scope: !288)
!297 = !DILocation(line: 109, column: 2, scope: !288)
!298 = !DILocation(line: 109, column: 8, scope: !288)
!299 = !DILocation(line: 109, column: 13, scope: !288)
!300 = !DILocation(line: 110, column: 66, scope: !288)
!301 = !DILocation(line: 110, column: 50, scope: !288)
!302 = !DILocation(line: 110, column: 56, scope: !288)
!303 = !DILocation(line: 110, column: 64, scope: !288)
!304 = !DILocation(line: 110, column: 28, scope: !288)
!305 = !DILocation(line: 110, column: 34, scope: !288)
!306 = !DILocation(line: 110, column: 48, scope: !288)
!307 = !DILocation(line: 110, column: 15, scope: !288)
!308 = !DILocation(line: 110, column: 21, scope: !288)
!309 = !DILocation(line: 110, column: 26, scope: !288)
!310 = !DILocation(line: 110, column: 2, scope: !288)
!311 = !DILocation(line: 110, column: 8, scope: !288)
!312 = !DILocation(line: 110, column: 13, scope: !288)
!313 = !DILocation(line: 111, column: 2, scope: !288)
!314 = distinct !DISubprogram(name: "ck_fifo_spsc_deinit", scope: !12, file: !12, line: 115, type: !315, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !79)
!315 = !DISubroutineType(types: !316)
!316 = !{null, !150, !317}
!317 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!318 = !DILocalVariable(name: "fifo", arg: 1, scope: !314, file: !12, line: 115, type: !150)
!319 = !DILocation(line: 115, column: 42, scope: !314)
!320 = !DILocalVariable(name: "garbage", arg: 2, scope: !314, file: !12, line: 115, type: !317)
!321 = !DILocation(line: 115, column: 76, scope: !314)
!322 = !DILocation(line: 118, column: 13, scope: !314)
!323 = !DILocation(line: 118, column: 19, scope: !314)
!324 = !DILocation(line: 118, column: 3, scope: !314)
!325 = !DILocation(line: 118, column: 11, scope: !314)
!326 = !DILocation(line: 119, column: 15, scope: !314)
!327 = !DILocation(line: 119, column: 21, scope: !314)
!328 = !DILocation(line: 119, column: 26, scope: !314)
!329 = !DILocation(line: 119, column: 2, scope: !314)
!330 = !DILocation(line: 119, column: 8, scope: !314)
!331 = !DILocation(line: 119, column: 13, scope: !314)
!332 = !DILocation(line: 120, column: 2, scope: !314)
!333 = distinct !DISubprogram(name: "ck_pr_fence_store", scope: !334, file: !334, line: 117, type: !335, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!334 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!335 = !DISubroutineType(types: !336)
!336 = !{null}
!337 = !DILocation(line: 117, column: 1, scope: !333)
!338 = distinct !DISubprogram(name: "ck_pr_md_store_ptr", scope: !339, file: !339, line: 159, type: !340, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !79)
!339 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "541343f389e38ab223846ef61e08c7c6")
!340 = !DISubroutineType(types: !341)
!341 = !{null, !5, !8}
!342 = !DILocalVariable(name: "target", arg: 1, scope: !338, file: !339, line: 159, type: !5)
!343 = !DILocation(line: 159, column: 1, scope: !338)
!344 = !DILocalVariable(name: "v", arg: 2, scope: !338, file: !339, line: 159, type: !8)
!345 = !{i64 2147978940}
!346 = distinct !DISubprogram(name: "ck_pr_fence_strict_store", scope: !339, file: !339, line: 73, type: !335, scopeLine: 73, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!347 = !DILocation(line: 73, column: 1, scope: !346)
!348 = !{i64 2147972587}
!349 = distinct !DISubprogram(name: "ck_pr_md_load_ptr", scope: !339, file: !339, line: 114, type: !350, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !79)
!350 = !DISubroutineType(types: !351)
!351 = !{!5, !8}
!352 = !DILocalVariable(name: "target", arg: 1, scope: !349, file: !339, line: 114, type: !8)
!353 = !DILocation(line: 114, column: 1, scope: !349)
!354 = !DILocalVariable(name: "r", scope: !349, file: !339, line: 114, type: !355)
!355 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!356 = !{i64 2147975279}
!357 = distinct !DISubprogram(name: "ck_spinlock_fas_init", scope: !54, file: !54, line: 47, type: !358, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !79)
!358 = !DISubroutineType(types: !359)
!359 = !{null, !360}
!360 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 64)
!361 = !DILocalVariable(name: "lock", arg: 1, scope: !357, file: !54, line: 47, type: !360)
!362 = !DILocation(line: 47, column: 46, scope: !357)
!363 = !DILocation(line: 50, column: 2, scope: !357)
!364 = !DILocation(line: 50, column: 8, scope: !357)
!365 = !DILocation(line: 50, column: 14, scope: !357)
!366 = !DILocation(line: 51, column: 2, scope: !357)
!367 = !DILocation(line: 52, column: 2, scope: !357)
!368 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !369, file: !369, line: 37, type: !335, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!369 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!370 = !DILocation(line: 40, column: 2, scope: !368)
!371 = !{i64 632104}
!372 = !DILocation(line: 41, column: 2, scope: !368)
