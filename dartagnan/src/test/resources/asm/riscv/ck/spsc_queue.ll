; ModuleID = 'benchmarks/ck/spsc_queue.c'
source_filename = "benchmarks/ck/spsc_queue.c"
target datalayout = "e-m:e-p:64:64-i64:64-i128:128-n32:64-S128"
target triple = "riscv64-unknown-linux-gnu"

%struct.ck_fifo_spsc = type { %struct.ck_spinlock_fas, ptr, [52 x i8], %struct.ck_spinlock_fas, ptr, ptr, ptr }
%struct.ck_spinlock_fas = type { i32 }
%struct.point_s = type { i32, i32 }
%struct.ck_fifo_spsc_entry = type { ptr, ptr }

@queue = dso_local global %struct.ck_fifo_spsc zeroinitializer, align 8, !dbg !0
@.str = private unnamed_addr constant [20 x i8] c"NULL point received\00", align 1, !dbg !14
@.str.1 = private unnamed_addr constant [39 x i8] c"point != NULL && \22NULL point received\22\00", align 1, !dbg !20
@.str.2 = private unnamed_addr constant [27 x i8] c"benchmarks/ck/spsc_queue.c\00", align 1, !dbg !25
@__PRETTY_FUNCTION__.consumer = private unnamed_addr constant [23 x i8] c"void *consumer(void *)\00", align 1, !dbg !30
@.str.3 = private unnamed_addr constant [21 x i8] c"point->x == point->y\00", align 1, !dbg !36
@.str.4 = private unnamed_addr constant [14 x i8] c"point->y == 1\00", align 1, !dbg !41

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @producer(ptr noundef %0) #0 !dbg !77 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !81, !DIExpression(), !82)
    #dbg_declare(ptr %3, !83, !DIExpression(), !86)
  store i32 0, ptr %3, align 4, !dbg !86
  br label %7, !dbg !87

7:                                                ; preds = %28, %1
  %8 = load i32, ptr %3, align 4, !dbg !88
  %9 = icmp slt i32 %8, 3, !dbg !90
  br i1 %9, label %10, label %31, !dbg !91

10:                                               ; preds = %7
    #dbg_declare(ptr %4, !92, !DIExpression(), !100)
  %11 = call noalias ptr @malloc(i64 noundef 8) #6, !dbg !101
  store ptr %11, ptr %4, align 8, !dbg !100
  %12 = load ptr, ptr %4, align 8, !dbg !102
  %13 = icmp eq ptr %12, null, !dbg !104
  br i1 %13, label %14, label %15, !dbg !105

14:                                               ; preds = %10
  call void @exit(i32 noundef signext 1) #7, !dbg !106
  unreachable, !dbg !106

15:                                               ; preds = %10
  %16 = load ptr, ptr %4, align 8, !dbg !108
  %17 = getelementptr inbounds %struct.point_s, ptr %16, i32 0, i32 0, !dbg !109
  store i32 1, ptr %17, align 4, !dbg !110
  %18 = load ptr, ptr %4, align 8, !dbg !111
  %19 = getelementptr inbounds %struct.point_s, ptr %18, i32 0, i32 1, !dbg !112
  store i32 1, ptr %19, align 4, !dbg !113
    #dbg_declare(ptr %5, !114, !DIExpression(), !117)
  %20 = call noalias ptr @malloc(i64 noundef 16) #6, !dbg !118
  store ptr %20, ptr %5, align 8, !dbg !117
  %21 = load ptr, ptr %5, align 8, !dbg !119
  %22 = icmp eq ptr %21, null, !dbg !121
  br i1 %22, label %23, label %25, !dbg !122

23:                                               ; preds = %15
  %24 = load ptr, ptr %4, align 8, !dbg !123
  call void @free(ptr noundef %24) #8, !dbg !125
  call void @exit(i32 noundef signext 1) #7, !dbg !126
  unreachable, !dbg !126

25:                                               ; preds = %15
  %26 = load ptr, ptr %5, align 8, !dbg !127
  %27 = load ptr, ptr %4, align 8, !dbg !128
  call void @ck_fifo_spsc_enqueue(ptr noundef @queue, ptr noundef %26, ptr noundef %27), !dbg !129
  br label %28, !dbg !130

28:                                               ; preds = %25
  %29 = load i32, ptr %3, align 4, !dbg !131
  %30 = add nsw i32 %29, 1, !dbg !131
  store i32 %30, ptr %3, align 4, !dbg !131
  br label %7, !dbg !132, !llvm.loop !133

31:                                               ; preds = %7
    #dbg_declare(ptr %6, !136, !DIExpression(), !137)
  %32 = call noalias ptr @malloc(i64 noundef 16) #6, !dbg !138
  store ptr %32, ptr %6, align 8, !dbg !137
  %33 = load ptr, ptr %6, align 8, !dbg !139
  %34 = icmp eq ptr %33, null, !dbg !141
  br i1 %34, label %35, label %36, !dbg !142

35:                                               ; preds = %31
  call void @exit(i32 noundef signext 1) #7, !dbg !143
  unreachable, !dbg !143

36:                                               ; preds = %31
  %37 = load ptr, ptr %6, align 8, !dbg !145
  call void @ck_fifo_spsc_enqueue(ptr noundef @queue, ptr noundef %37, ptr noundef null), !dbg !146
  ret ptr null, !dbg !147
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef signext) #2

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_fifo_spsc_enqueue(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !148 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !152, !DIExpression(), !153)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !154, !DIExpression(), !155)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !156, !DIExpression(), !157)
  %7 = load ptr, ptr %6, align 8, !dbg !158
  %8 = load ptr, ptr %5, align 8, !dbg !159
  %9 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %8, i32 0, i32 0, !dbg !160
  store ptr %7, ptr %9, align 8, !dbg !161
  %10 = load ptr, ptr %5, align 8, !dbg !162
  %11 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %10, i32 0, i32 1, !dbg !163
  store ptr null, ptr %11, align 8, !dbg !164
  call void @ck_pr_fence_store(), !dbg !165
  %12 = load ptr, ptr %4, align 8, !dbg !166
  %13 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %12, i32 0, i32 4, !dbg !166
  %14 = load ptr, ptr %13, align 8, !dbg !166
  %15 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %14, i32 0, i32 1, !dbg !166
  %16 = load ptr, ptr %5, align 8, !dbg !166
  call void @ck_pr_md_store_ptr(ptr noundef %15, ptr noundef %16), !dbg !166
  %17 = load ptr, ptr %5, align 8, !dbg !167
  %18 = load ptr, ptr %4, align 8, !dbg !168
  %19 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %18, i32 0, i32 4, !dbg !169
  store ptr %17, ptr %19, align 8, !dbg !170
  ret void, !dbg !171
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @consumer(ptr noundef %0) #0 !dbg !172 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i8, align 1
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !173, !DIExpression(), !174)
    #dbg_declare(ptr %3, !175, !DIExpression(), !176)
    #dbg_declare(ptr %4, !177, !DIExpression(), !179)
  store i32 0, ptr %4, align 4, !dbg !179
  br label %6, !dbg !180

6:                                                ; preds = %39, %1
  %7 = load i32, ptr %4, align 4, !dbg !181
  %8 = icmp slt i32 %7, 3, !dbg !183
  br i1 %8, label %9, label %42, !dbg !184

9:                                                ; preds = %6
    #dbg_declare(ptr %5, !185, !DIExpression(), !188)
  %10 = call zeroext i1 @ck_fifo_spsc_dequeue(ptr noundef @queue, ptr noundef %3), !dbg !189
  %11 = zext i1 %10 to i8, !dbg !188
  store i8 %11, ptr %5, align 1, !dbg !188
  %12 = load i8, ptr %5, align 1, !dbg !190
  %13 = trunc i8 %12 to i1, !dbg !190
  %14 = zext i1 %13 to i32, !dbg !190
  call void @__VERIFIER_assume(i32 noundef signext %14), !dbg !191
  %15 = load ptr, ptr %3, align 8, !dbg !192
  %16 = icmp ne ptr %15, null, !dbg !192
  br i1 %16, label %17, label %19, !dbg !192

17:                                               ; preds = %9
  br i1 true, label %18, label %19, !dbg !195

18:                                               ; preds = %17
  br label %20, !dbg !195

19:                                               ; preds = %17, %9
  call void @__assert_fail(ptr noundef @.str.1, ptr noundef @.str.2, i32 noundef signext 63, ptr noundef @__PRETTY_FUNCTION__.consumer) #9, !dbg !192
  unreachable, !dbg !192

20:                                               ; preds = %18
  %21 = load ptr, ptr %3, align 8, !dbg !196
  %22 = getelementptr inbounds %struct.point_s, ptr %21, i32 0, i32 0, !dbg !196
  %23 = load i32, ptr %22, align 4, !dbg !196
  %24 = load ptr, ptr %3, align 8, !dbg !196
  %25 = getelementptr inbounds %struct.point_s, ptr %24, i32 0, i32 1, !dbg !196
  %26 = load i32, ptr %25, align 4, !dbg !196
  %27 = icmp eq i32 %23, %26, !dbg !196
  br i1 %27, label %28, label %29, !dbg !199

28:                                               ; preds = %20
  br label %30, !dbg !199

29:                                               ; preds = %20
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.2, i32 noundef signext 64, ptr noundef @__PRETTY_FUNCTION__.consumer) #9, !dbg !196
  unreachable, !dbg !196

30:                                               ; preds = %28
  %31 = load ptr, ptr %3, align 8, !dbg !200
  %32 = getelementptr inbounds %struct.point_s, ptr %31, i32 0, i32 1, !dbg !200
  %33 = load i32, ptr %32, align 4, !dbg !200
  %34 = icmp eq i32 %33, 1, !dbg !200
  br i1 %34, label %35, label %36, !dbg !203

35:                                               ; preds = %30
  br label %37, !dbg !203

36:                                               ; preds = %30
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.2, i32 noundef signext 65, ptr noundef @__PRETTY_FUNCTION__.consumer) #9, !dbg !200
  unreachable, !dbg !200

37:                                               ; preds = %35
  %38 = load ptr, ptr %3, align 8, !dbg !204
  call void @free(ptr noundef %38) #8, !dbg !205
  br label %39, !dbg !206

39:                                               ; preds = %37
  %40 = load i32, ptr %4, align 4, !dbg !207
  %41 = add nsw i32 %40, 1, !dbg !207
  store i32 %41, ptr %4, align 4, !dbg !207
  br label %6, !dbg !208, !llvm.loop !209

42:                                               ; preds = %6
  ret ptr null, !dbg !211
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i1 @ck_fifo_spsc_dequeue(ptr noundef %0, ptr noundef %1) #0 !dbg !212 {
  %3 = alloca i1, align 1
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !215, !DIExpression(), !216)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !217, !DIExpression(), !218)
    #dbg_declare(ptr %6, !219, !DIExpression(), !220)
  %7 = load ptr, ptr %4, align 8, !dbg !221
  %8 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %7, i32 0, i32 1, !dbg !221
  %9 = load ptr, ptr %8, align 8, !dbg !221
  %10 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %9, i32 0, i32 1, !dbg !221
  %11 = call ptr @ck_pr_md_load_ptr(ptr noundef %10), !dbg !221
  store ptr %11, ptr %6, align 8, !dbg !222
  %12 = load ptr, ptr %6, align 8, !dbg !223
  %13 = icmp eq ptr %12, null, !dbg !225
  br i1 %13, label %14, label %15, !dbg !226

14:                                               ; preds = %2
  store i1 false, ptr %3, align 1, !dbg !227
  br label %23, !dbg !227

15:                                               ; preds = %2
  %16 = load ptr, ptr %5, align 8, !dbg !228
  %17 = load ptr, ptr %6, align 8, !dbg !228
  %18 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %17, i32 0, i32 0, !dbg !228
  %19 = load ptr, ptr %18, align 8, !dbg !228
  call void @ck_pr_md_store_ptr(ptr noundef %16, ptr noundef %19), !dbg !228
  call void @ck_pr_fence_store(), !dbg !229
  %20 = load ptr, ptr %4, align 8, !dbg !230
  %21 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %20, i32 0, i32 1, !dbg !230
  %22 = load ptr, ptr %6, align 8, !dbg !230
  call void @ck_pr_md_store_ptr(ptr noundef %21, ptr noundef %22), !dbg !230
  store i1 true, ptr %3, align 1, !dbg !231
  br label %23, !dbg !231

23:                                               ; preds = %15, %14
  %24 = load i1, ptr %3, align 1, !dbg !232
  ret i1 %24, !dbg !232
}

declare void @__VERIFIER_assume(i32 noundef signext) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef signext, ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define dso_local signext i32 @main() #0 !dbg !233 {
  %1 = alloca i32, align 4
  %2 = alloca [2 x i64], align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !236, !DIExpression(), !243)
    #dbg_declare(ptr %3, !244, !DIExpression(), !245)
  %6 = call noalias ptr @malloc(i64 noundef 16) #6, !dbg !246
  store ptr %6, ptr %3, align 8, !dbg !245
  %7 = load ptr, ptr %3, align 8, !dbg !247
  %8 = icmp eq ptr %7, null, !dbg !249
  br i1 %8, label %9, label %10, !dbg !250

9:                                                ; preds = %0
  call void @exit(i32 noundef signext 1) #7, !dbg !251
  unreachable, !dbg !251

10:                                               ; preds = %0
  %11 = load ptr, ptr %3, align 8, !dbg !253
  call void @ck_fifo_spsc_init(ptr noundef @queue, ptr noundef %11), !dbg !254
  %12 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 0, !dbg !255
  %13 = call signext i32 @pthread_create(ptr noundef %12, ptr noundef null, ptr noundef @producer, ptr noundef null) #8, !dbg !257
  %14 = icmp ne i32 %13, 0, !dbg !258
  br i1 %14, label %19, label %15, !dbg !259

15:                                               ; preds = %10
  %16 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 1, !dbg !260
  %17 = call signext i32 @pthread_create(ptr noundef %16, ptr noundef null, ptr noundef @consumer, ptr noundef null) #8, !dbg !261
  %18 = icmp ne i32 %17, 0, !dbg !262
  br i1 %18, label %19, label %20, !dbg !263

19:                                               ; preds = %15, %10
  call void @exit(i32 noundef signext 1) #7, !dbg !264
  unreachable, !dbg !264

20:                                               ; preds = %15
    #dbg_declare(ptr %4, !266, !DIExpression(), !268)
  store i32 0, ptr %4, align 4, !dbg !268
  br label %21, !dbg !269

21:                                               ; preds = %30, %20
  %22 = load i32, ptr %4, align 4, !dbg !270
  %23 = icmp slt i32 %22, 2, !dbg !272
  br i1 %23, label %24, label %33, !dbg !273

24:                                               ; preds = %21
  %25 = load i32, ptr %4, align 4, !dbg !274
  %26 = sext i32 %25 to i64, !dbg !276
  %27 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 %26, !dbg !276
  %28 = load i64, ptr %27, align 8, !dbg !276
  %29 = call signext i32 @pthread_join(i64 noundef %28, ptr noundef null), !dbg !277
  br label %30, !dbg !278

30:                                               ; preds = %24
  %31 = load i32, ptr %4, align 4, !dbg !279
  %32 = add nsw i32 %31, 1, !dbg !279
  store i32 %32, ptr %4, align 4, !dbg !279
  br label %21, !dbg !280, !llvm.loop !281

33:                                               ; preds = %21
    #dbg_declare(ptr %5, !283, !DIExpression(), !284)
  call void @ck_fifo_spsc_deinit(ptr noundef @queue, ptr noundef %5), !dbg !285
  %34 = load ptr, ptr %5, align 8, !dbg !286
  call void @free(ptr noundef %34) #8, !dbg !287
  ret i32 0, !dbg !288
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_fifo_spsc_init(ptr noundef %0, ptr noundef %1) #0 !dbg !289 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !292, !DIExpression(), !293)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !294, !DIExpression(), !295)
  %5 = load ptr, ptr %3, align 8, !dbg !296
  %6 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %5, i32 0, i32 0, !dbg !296
  call void @ck_spinlock_fas_init(ptr noundef %6), !dbg !296
  %7 = load ptr, ptr %3, align 8, !dbg !297
  %8 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %7, i32 0, i32 3, !dbg !297
  call void @ck_spinlock_fas_init(ptr noundef %8), !dbg !297
  %9 = load ptr, ptr %4, align 8, !dbg !298
  %10 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %9, i32 0, i32 1, !dbg !299
  store ptr null, ptr %10, align 8, !dbg !300
  %11 = load ptr, ptr %4, align 8, !dbg !301
  %12 = load ptr, ptr %3, align 8, !dbg !302
  %13 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %12, i32 0, i32 6, !dbg !303
  store ptr %11, ptr %13, align 8, !dbg !304
  %14 = load ptr, ptr %3, align 8, !dbg !305
  %15 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %14, i32 0, i32 5, !dbg !306
  store ptr %11, ptr %15, align 8, !dbg !307
  %16 = load ptr, ptr %3, align 8, !dbg !308
  %17 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %16, i32 0, i32 4, !dbg !309
  store ptr %11, ptr %17, align 8, !dbg !310
  %18 = load ptr, ptr %3, align 8, !dbg !311
  %19 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %18, i32 0, i32 1, !dbg !312
  store ptr %11, ptr %19, align 8, !dbg !313
  ret void, !dbg !314
}

; Function Attrs: nounwind
declare signext i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

declare signext i32 @pthread_join(i64 noundef, ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_fifo_spsc_deinit(ptr noundef %0, ptr noundef %1) #0 !dbg !315 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !319, !DIExpression(), !320)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !321, !DIExpression(), !322)
  %5 = load ptr, ptr %3, align 8, !dbg !323
  %6 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %5, i32 0, i32 6, !dbg !324
  %7 = load ptr, ptr %6, align 8, !dbg !324
  %8 = load ptr, ptr %4, align 8, !dbg !325
  store ptr %7, ptr %8, align 8, !dbg !326
  %9 = load ptr, ptr %3, align 8, !dbg !327
  %10 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %9, i32 0, i32 4, !dbg !328
  store ptr null, ptr %10, align 8, !dbg !329
  %11 = load ptr, ptr %3, align 8, !dbg !330
  %12 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %11, i32 0, i32 1, !dbg !331
  store ptr null, ptr %12, align 8, !dbg !332
  ret void, !dbg !333
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_store() #0 !dbg !334 {
  call void @ck_pr_fence_strict_store(), !dbg !338
  ret void, !dbg !338
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_ptr(ptr noundef %0, ptr noundef %1) #0 !dbg !339 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !345, !DIExpression(), !346)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !347, !DIExpression(), !346)
  %5 = load ptr, ptr %3, align 8, !dbg !346
  %6 = load ptr, ptr %4, align 8, !dbg !346
  call void asm sideeffect "sd $1, 0($0)", "r,r,~{memory}"(ptr %5, ptr %6) #8, !dbg !346, !srcloc !348
  ret void, !dbg !346
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_store() #0 !dbg !349 {
  call void asm sideeffect "fence w,w", "~{memory}"() #8, !dbg !350, !srcloc !351
  ret void, !dbg !350
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_pr_md_load_ptr(ptr noundef %0) #0 !dbg !352 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !355, !DIExpression(), !356)
    #dbg_declare(ptr %3, !357, !DIExpression(), !356)
  store i64 0, ptr %3, align 8, !dbg !356
  %4 = load ptr, ptr %2, align 8, !dbg !356
  %5 = call i64 asm sideeffect "ld $0, 0($1)\0A", "=r,r,~{memory}"(ptr %4) #8, !dbg !356, !srcloc !359
  store i64 %5, ptr %3, align 8, !dbg !356
  %6 = load i64, ptr %3, align 8, !dbg !356
  %7 = inttoptr i64 %6 to ptr, !dbg !356
  ret ptr %7, !dbg !356
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_fas_init(ptr noundef %0) #0 !dbg !360 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !364, !DIExpression(), !365)
  %3 = load ptr, ptr %2, align 8, !dbg !366
  %4 = getelementptr inbounds %struct.ck_spinlock_fas, ptr %3, i32 0, i32 0, !dbg !367
  store i32 0, ptr %4, align 4, !dbg !368
  call void @ck_pr_barrier(), !dbg !369
  ret void, !dbg !370
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_barrier() #0 !dbg !371 {
  call void asm sideeffect "", "~{memory}"() #8, !dbg !373, !srcloc !374
  ret void, !dbg !375
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv64" "target-features"="+64bit,+a,+c,+d,+f,+m,+relax,+zicsr,+zmmul,-b,-e,-experimental-smmpm,-experimental-smnpm,-experimental-ssnpm,-experimental-sspm,-experimental-ssqosid,-experimental-supm,-experimental-zacas,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-h,-shcounterenw,-shgatpa,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcsrind,-smepmp,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-v,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xsfcease,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zaamo,-zabha,-zalrsc,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zca,-zcb,-zcd,-zce,-zcf,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccif,-zicclsm,-ziccrse,-zicntr,-zicond,-zifencei,-zihintntl,-zihintpause,-zihpm,-zimop,-zk,-zkn,-zknd,-zkne,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #1 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv64" "target-features"="+64bit,+a,+c,+d,+f,+m,+relax,+zicsr,+zmmul,-b,-e,-experimental-smmpm,-experimental-smnpm,-experimental-ssnpm,-experimental-sspm,-experimental-ssqosid,-experimental-supm,-experimental-zacas,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-h,-shcounterenw,-shgatpa,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcsrind,-smepmp,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-v,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xsfcease,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zaamo,-zabha,-zalrsc,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zca,-zcb,-zcd,-zce,-zcf,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccif,-zicclsm,-ziccrse,-zicntr,-zicond,-zifencei,-zihintntl,-zihintpause,-zihpm,-zimop,-zk,-zkn,-zknd,-zkne,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #2 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv64" "target-features"="+64bit,+a,+c,+d,+f,+m,+relax,+zicsr,+zmmul,-b,-e,-experimental-smmpm,-experimental-smnpm,-experimental-ssnpm,-experimental-sspm,-experimental-ssqosid,-experimental-supm,-experimental-zacas,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-h,-shcounterenw,-shgatpa,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcsrind,-smepmp,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-v,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xsfcease,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zaamo,-zabha,-zalrsc,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zca,-zcb,-zcd,-zce,-zcf,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccif,-zicclsm,-ziccrse,-zicntr,-zicond,-zifencei,-zihintntl,-zihintpause,-zihpm,-zimop,-zk,-zkn,-zknd,-zkne,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #3 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv64" "target-features"="+64bit,+a,+c,+d,+f,+m,+relax,+zicsr,+zmmul,-b,-e,-experimental-smmpm,-experimental-smnpm,-experimental-ssnpm,-experimental-sspm,-experimental-ssqosid,-experimental-supm,-experimental-zacas,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-h,-shcounterenw,-shgatpa,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcsrind,-smepmp,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-v,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xsfcease,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zaamo,-zabha,-zalrsc,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zca,-zcb,-zcd,-zce,-zcf,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccif,-zicclsm,-ziccrse,-zicntr,-zicond,-zifencei,-zihintntl,-zihintpause,-zihpm,-zimop,-zk,-zkn,-zknd,-zkne,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv64" "target-features"="+64bit,+a,+c,+d,+f,+m,+relax,+zicsr,+zmmul,-b,-e,-experimental-smmpm,-experimental-smnpm,-experimental-ssnpm,-experimental-sspm,-experimental-ssqosid,-experimental-supm,-experimental-zacas,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-h,-shcounterenw,-shgatpa,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcsrind,-smepmp,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-v,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xsfcease,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zaamo,-zabha,-zalrsc,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zca,-zcb,-zcd,-zce,-zcf,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccif,-zicclsm,-ziccrse,-zicntr,-zicond,-zifencei,-zihintntl,-zihintpause,-zihpm,-zimop,-zk,-zkn,-zknd,-zkne,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #5 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv64" "target-features"="+64bit,+a,+c,+d,+f,+m,+relax,+zicsr,+zmmul,-b,-e,-experimental-smmpm,-experimental-smnpm,-experimental-ssnpm,-experimental-sspm,-experimental-ssqosid,-experimental-supm,-experimental-zacas,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-h,-shcounterenw,-shgatpa,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcsrind,-smepmp,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-v,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xsfcease,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zaamo,-zabha,-zalrsc,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zca,-zcb,-zcd,-zce,-zcf,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccif,-zicclsm,-ziccrse,-zicntr,-zicond,-zifencei,-zihintntl,-zihintpause,-zihpm,-zimop,-zk,-zkn,-zknd,-zkne,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { noreturn nounwind }
attributes #8 = { nounwind }
attributes #9 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!65, !66, !67, !68, !69, !71, !72, !73, !74, !75}
!llvm.ident = !{!76}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "queue", scope: !2, file: !3, line: 21, type: !46, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/spsc_queue.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "7bec67ad4368bbed4d80bc0489a6ba84")
!4 = !{!5, !6, !7}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_fifo_spsc_entry", file: !9, line: 39, size: 128, elements: !10)
!9 = !DIFile(filename: "ck/include/ck_fifo.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "252298fd696ccc816ddf53f92a49d2df")
!10 = !{!11, !12}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !8, file: !9, line: 40, baseType: !5, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !8, file: !9, line: 41, baseType: !7, size: 64, offset: 64)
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
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_fifo_spsc", file: !9, line: 45, size: 768, elements: !48)
!48 = !{!49, !56, !57, !61, !62, !63, !64}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "m_head", scope: !47, file: !9, line: 46, baseType: !50, size: 32)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_fas_t", file: !51, line: 42, baseType: !52)
!51 = !DIFile(filename: "ck/include/spinlock/fas.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "999805093e3ea65ae15690fa7c76e04b")
!52 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_fas", file: !51, line: 39, size: 32, elements: !53)
!53 = !{!54}
!54 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !52, file: !51, line: 40, baseType: !55, size: 32)
!55 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !47, file: !9, line: 47, baseType: !7, size: 64, offset: 64)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !47, file: !9, line: 48, baseType: !58, size: 416, offset: 128)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 416, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 52)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "m_tail", scope: !47, file: !9, line: 49, baseType: !50, size: 32, offset: 544)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !47, file: !9, line: 50, baseType: !7, size: 64, offset: 576)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "head_snapshot", scope: !47, file: !9, line: 51, baseType: !7, size: 64, offset: 640)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "garbage", scope: !47, file: !9, line: 52, baseType: !7, size: 64, offset: 704)
!65 = !{i32 7, !"Dwarf Version", i32 5}
!66 = !{i32 2, !"Debug Info Version", i32 3}
!67 = !{i32 1, !"wchar_size", i32 4}
!68 = !{i32 1, !"target-abi", !"lp64d"}
!69 = !{i32 6, !"riscv-isa", !70}
!70 = !{!"rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"}
!71 = !{i32 8, !"PIC Level", i32 2}
!72 = !{i32 7, !"PIE Level", i32 2}
!73 = !{i32 7, !"uwtable", i32 2}
!74 = !{i32 7, !"frame-pointer", i32 2}
!75 = !{i32 8, !"SmallDataLimit", i32 8}
!76 = !{!"Debian clang version 19.1.7 (3+b1)"}
!77 = distinct !DISubprogram(name: "producer", scope: !3, file: !3, line: 23, type: !78, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !80)
!78 = !DISubroutineType(types: !79)
!79 = !{!5, !5}
!80 = !{}
!81 = !DILocalVariable(name: "arg", arg: 1, scope: !77, file: !3, line: 23, type: !5)
!82 = !DILocation(line: 23, column: 22, scope: !77)
!83 = !DILocalVariable(name: "i", scope: !84, file: !3, line: 25, type: !85)
!84 = distinct !DILexicalBlock(scope: !77, file: !3, line: 25, column: 5)
!85 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!86 = !DILocation(line: 25, column: 14, scope: !84)
!87 = !DILocation(line: 25, column: 10, scope: !84)
!88 = !DILocation(line: 25, column: 21, scope: !89)
!89 = distinct !DILexicalBlock(scope: !84, file: !3, line: 25, column: 5)
!90 = !DILocation(line: 25, column: 23, scope: !89)
!91 = !DILocation(line: 25, column: 5, scope: !84)
!92 = !DILocalVariable(name: "point", scope: !93, file: !3, line: 27, type: !94)
!93 = distinct !DILexicalBlock(scope: !89, file: !3, line: 26, column: 5)
!94 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !95, size: 64)
!95 = !DIDerivedType(tag: DW_TAG_typedef, name: "point_t", file: !3, line: 19, baseType: !96)
!96 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "point_s", file: !3, line: 15, size: 64, elements: !97)
!97 = !{!98, !99}
!98 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !96, file: !3, line: 17, baseType: !55, size: 32)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !96, file: !3, line: 18, baseType: !55, size: 32, offset: 32)
!100 = !DILocation(line: 27, column: 18, scope: !93)
!101 = !DILocation(line: 27, column: 26, scope: !93)
!102 = !DILocation(line: 28, column: 13, scope: !103)
!103 = distinct !DILexicalBlock(scope: !93, file: !3, line: 28, column: 13)
!104 = !DILocation(line: 28, column: 19, scope: !103)
!105 = !DILocation(line: 28, column: 13, scope: !93)
!106 = !DILocation(line: 30, column: 13, scope: !107)
!107 = distinct !DILexicalBlock(scope: !103, file: !3, line: 29, column: 9)
!108 = !DILocation(line: 33, column: 9, scope: !93)
!109 = !DILocation(line: 33, column: 16, scope: !93)
!110 = !DILocation(line: 33, column: 18, scope: !93)
!111 = !DILocation(line: 34, column: 9, scope: !93)
!112 = !DILocation(line: 34, column: 16, scope: !93)
!113 = !DILocation(line: 34, column: 18, scope: !93)
!114 = !DILocalVariable(name: "entry", scope: !93, file: !3, line: 36, type: !115)
!115 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !116, size: 64)
!116 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_fifo_spsc_entry_t", file: !9, line: 43, baseType: !8)
!117 = !DILocation(line: 36, column: 31, scope: !93)
!118 = !DILocation(line: 36, column: 39, scope: !93)
!119 = !DILocation(line: 37, column: 13, scope: !120)
!120 = distinct !DILexicalBlock(scope: !93, file: !3, line: 37, column: 13)
!121 = !DILocation(line: 37, column: 19, scope: !120)
!122 = !DILocation(line: 37, column: 13, scope: !93)
!123 = !DILocation(line: 39, column: 18, scope: !124)
!124 = distinct !DILexicalBlock(scope: !120, file: !3, line: 38, column: 9)
!125 = !DILocation(line: 39, column: 13, scope: !124)
!126 = !DILocation(line: 40, column: 13, scope: !124)
!127 = !DILocation(line: 43, column: 38, scope: !93)
!128 = !DILocation(line: 43, column: 45, scope: !93)
!129 = !DILocation(line: 43, column: 9, scope: !93)
!130 = !DILocation(line: 44, column: 5, scope: !93)
!131 = !DILocation(line: 25, column: 45, scope: !89)
!132 = !DILocation(line: 25, column: 5, scope: !89)
!133 = distinct !{!133, !91, !134, !135}
!134 = !DILocation(line: 44, column: 5, scope: !84)
!135 = !{!"llvm.loop.mustprogress"}
!136 = !DILocalVariable(name: "entry", scope: !77, file: !3, line: 46, type: !115)
!137 = !DILocation(line: 46, column: 27, scope: !77)
!138 = !DILocation(line: 46, column: 35, scope: !77)
!139 = !DILocation(line: 47, column: 9, scope: !140)
!140 = distinct !DILexicalBlock(scope: !77, file: !3, line: 47, column: 9)
!141 = !DILocation(line: 47, column: 15, scope: !140)
!142 = !DILocation(line: 47, column: 9, scope: !77)
!143 = !DILocation(line: 49, column: 9, scope: !144)
!144 = distinct !DILexicalBlock(scope: !140, file: !3, line: 48, column: 5)
!145 = !DILocation(line: 51, column: 34, scope: !77)
!146 = !DILocation(line: 51, column: 5, scope: !77)
!147 = !DILocation(line: 53, column: 5, scope: !77)
!148 = distinct !DISubprogram(name: "ck_fifo_spsc_enqueue", scope: !9, file: !9, line: 124, type: !149, scopeLine: 127, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !80)
!149 = !DISubroutineType(types: !150)
!150 = !{null, !151, !7, !5}
!151 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!152 = !DILocalVariable(name: "fifo", arg: 1, scope: !148, file: !9, line: 124, type: !151)
!153 = !DILocation(line: 124, column: 43, scope: !148)
!154 = !DILocalVariable(name: "entry", arg: 2, scope: !148, file: !9, line: 125, type: !7)
!155 = !DILocation(line: 125, column: 35, scope: !148)
!156 = !DILocalVariable(name: "value", arg: 3, scope: !148, file: !9, line: 126, type: !5)
!157 = !DILocation(line: 126, column: 14, scope: !148)
!158 = !DILocation(line: 129, column: 17, scope: !148)
!159 = !DILocation(line: 129, column: 2, scope: !148)
!160 = !DILocation(line: 129, column: 9, scope: !148)
!161 = !DILocation(line: 129, column: 15, scope: !148)
!162 = !DILocation(line: 130, column: 2, scope: !148)
!163 = !DILocation(line: 130, column: 9, scope: !148)
!164 = !DILocation(line: 130, column: 14, scope: !148)
!165 = !DILocation(line: 133, column: 2, scope: !148)
!166 = !DILocation(line: 134, column: 2, scope: !148)
!167 = !DILocation(line: 135, column: 15, scope: !148)
!168 = !DILocation(line: 135, column: 2, scope: !148)
!169 = !DILocation(line: 135, column: 8, scope: !148)
!170 = !DILocation(line: 135, column: 13, scope: !148)
!171 = !DILocation(line: 136, column: 2, scope: !148)
!172 = distinct !DISubprogram(name: "consumer", scope: !3, file: !3, line: 55, type: !78, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !80)
!173 = !DILocalVariable(name: "arg", arg: 1, scope: !172, file: !3, line: 55, type: !5)
!174 = !DILocation(line: 55, column: 22, scope: !172)
!175 = !DILocalVariable(name: "point", scope: !172, file: !3, line: 57, type: !94)
!176 = !DILocation(line: 57, column: 14, scope: !172)
!177 = !DILocalVariable(name: "i", scope: !178, file: !3, line: 59, type: !85)
!178 = distinct !DILexicalBlock(scope: !172, file: !3, line: 59, column: 5)
!179 = !DILocation(line: 59, column: 14, scope: !178)
!180 = !DILocation(line: 59, column: 10, scope: !178)
!181 = !DILocation(line: 59, column: 21, scope: !182)
!182 = distinct !DILexicalBlock(scope: !178, file: !3, line: 59, column: 5)
!183 = !DILocation(line: 59, column: 23, scope: !182)
!184 = !DILocation(line: 59, column: 5, scope: !178)
!185 = !DILocalVariable(name: "res", scope: !186, file: !3, line: 61, type: !187)
!186 = distinct !DILexicalBlock(scope: !182, file: !3, line: 60, column: 5)
!187 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!188 = !DILocation(line: 61, column: 14, scope: !186)
!189 = !DILocation(line: 61, column: 20, scope: !186)
!190 = !DILocation(line: 62, column: 27, scope: !186)
!191 = !DILocation(line: 62, column: 9, scope: !186)
!192 = !DILocation(line: 63, column: 9, scope: !193)
!193 = distinct !DILexicalBlock(scope: !194, file: !3, line: 63, column: 9)
!194 = distinct !DILexicalBlock(scope: !186, file: !3, line: 63, column: 9)
!195 = !DILocation(line: 63, column: 9, scope: !194)
!196 = !DILocation(line: 64, column: 9, scope: !197)
!197 = distinct !DILexicalBlock(scope: !198, file: !3, line: 64, column: 9)
!198 = distinct !DILexicalBlock(scope: !186, file: !3, line: 64, column: 9)
!199 = !DILocation(line: 64, column: 9, scope: !198)
!200 = !DILocation(line: 65, column: 9, scope: !201)
!201 = distinct !DILexicalBlock(scope: !202, file: !3, line: 65, column: 9)
!202 = distinct !DILexicalBlock(scope: !186, file: !3, line: 65, column: 9)
!203 = !DILocation(line: 65, column: 9, scope: !202)
!204 = !DILocation(line: 67, column: 14, scope: !186)
!205 = !DILocation(line: 67, column: 9, scope: !186)
!206 = !DILocation(line: 68, column: 5, scope: !186)
!207 = !DILocation(line: 59, column: 45, scope: !182)
!208 = !DILocation(line: 59, column: 5, scope: !182)
!209 = distinct !{!209, !184, !210, !135}
!210 = !DILocation(line: 68, column: 5, scope: !178)
!211 = !DILocation(line: 70, column: 5, scope: !172)
!212 = distinct !DISubprogram(name: "ck_fifo_spsc_dequeue", scope: !9, file: !9, line: 140, type: !213, scopeLine: 141, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !80)
!213 = !DISubroutineType(types: !214)
!214 = !{!187, !151, !5}
!215 = !DILocalVariable(name: "fifo", arg: 1, scope: !212, file: !9, line: 140, type: !151)
!216 = !DILocation(line: 140, column: 43, scope: !212)
!217 = !DILocalVariable(name: "value", arg: 2, scope: !212, file: !9, line: 140, type: !5)
!218 = !DILocation(line: 140, column: 55, scope: !212)
!219 = !DILocalVariable(name: "entry", scope: !212, file: !9, line: 142, type: !7)
!220 = !DILocation(line: 142, column: 29, scope: !212)
!221 = !DILocation(line: 149, column: 10, scope: !212)
!222 = !DILocation(line: 149, column: 8, scope: !212)
!223 = !DILocation(line: 150, column: 6, scope: !224)
!224 = distinct !DILexicalBlock(scope: !212, file: !9, line: 150, column: 6)
!225 = !DILocation(line: 150, column: 12, scope: !224)
!226 = !DILocation(line: 150, column: 6, scope: !212)
!227 = !DILocation(line: 151, column: 3, scope: !224)
!228 = !DILocation(line: 154, column: 2, scope: !212)
!229 = !DILocation(line: 155, column: 2, scope: !212)
!230 = !DILocation(line: 156, column: 2, scope: !212)
!231 = !DILocation(line: 157, column: 2, scope: !212)
!232 = !DILocation(line: 158, column: 1, scope: !212)
!233 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 73, type: !234, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !80)
!234 = !DISubroutineType(types: !235)
!235 = !{!85}
!236 = !DILocalVariable(name: "threads", scope: !233, file: !3, line: 75, type: !237)
!237 = !DICompositeType(tag: DW_TAG_array_type, baseType: !238, size: 128, elements: !241)
!238 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !239, line: 27, baseType: !240)
!239 = !DIFile(filename: "/usr/riscv64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!240 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!241 = !{!242}
!242 = !DISubrange(count: 2)
!243 = !DILocation(line: 75, column: 15, scope: !233)
!244 = !DILocalVariable(name: "initial_entry", scope: !233, file: !3, line: 77, type: !115)
!245 = !DILocation(line: 77, column: 27, scope: !233)
!246 = !DILocation(line: 77, column: 43, scope: !233)
!247 = !DILocation(line: 78, column: 9, scope: !248)
!248 = distinct !DILexicalBlock(scope: !233, file: !3, line: 78, column: 9)
!249 = !DILocation(line: 78, column: 23, scope: !248)
!250 = !DILocation(line: 78, column: 9, scope: !233)
!251 = !DILocation(line: 80, column: 9, scope: !252)
!252 = distinct !DILexicalBlock(scope: !248, file: !3, line: 79, column: 5)
!253 = !DILocation(line: 82, column: 31, scope: !233)
!254 = !DILocation(line: 82, column: 5, scope: !233)
!255 = !DILocation(line: 84, column: 25, scope: !256)
!256 = distinct !DILexicalBlock(scope: !233, file: !3, line: 84, column: 9)
!257 = !DILocation(line: 84, column: 9, scope: !256)
!258 = !DILocation(line: 84, column: 59, scope: !256)
!259 = !DILocation(line: 84, column: 64, scope: !256)
!260 = !DILocation(line: 85, column: 25, scope: !256)
!261 = !DILocation(line: 85, column: 9, scope: !256)
!262 = !DILocation(line: 85, column: 59, scope: !256)
!263 = !DILocation(line: 84, column: 9, scope: !233)
!264 = !DILocation(line: 87, column: 9, scope: !265)
!265 = distinct !DILexicalBlock(scope: !256, file: !3, line: 86, column: 5)
!266 = !DILocalVariable(name: "i", scope: !267, file: !3, line: 90, type: !85)
!267 = distinct !DILexicalBlock(scope: !233, file: !3, line: 90, column: 5)
!268 = !DILocation(line: 90, column: 14, scope: !267)
!269 = !DILocation(line: 90, column: 10, scope: !267)
!270 = !DILocation(line: 90, column: 21, scope: !271)
!271 = distinct !DILexicalBlock(scope: !267, file: !3, line: 90, column: 5)
!272 = !DILocation(line: 90, column: 23, scope: !271)
!273 = !DILocation(line: 90, column: 5, scope: !267)
!274 = !DILocation(line: 92, column: 30, scope: !275)
!275 = distinct !DILexicalBlock(scope: !271, file: !3, line: 91, column: 5)
!276 = !DILocation(line: 92, column: 22, scope: !275)
!277 = !DILocation(line: 92, column: 9, scope: !275)
!278 = !DILocation(line: 93, column: 5, scope: !275)
!279 = !DILocation(line: 90, column: 36, scope: !271)
!280 = !DILocation(line: 90, column: 5, scope: !271)
!281 = distinct !{!281, !273, !282, !135}
!282 = !DILocation(line: 93, column: 5, scope: !267)
!283 = !DILocalVariable(name: "garbage", scope: !233, file: !3, line: 95, type: !115)
!284 = !DILocation(line: 95, column: 27, scope: !233)
!285 = !DILocation(line: 96, column: 5, scope: !233)
!286 = !DILocation(line: 97, column: 10, scope: !233)
!287 = !DILocation(line: 97, column: 5, scope: !233)
!288 = !DILocation(line: 99, column: 5, scope: !233)
!289 = distinct !DISubprogram(name: "ck_fifo_spsc_init", scope: !9, file: !9, line: 103, type: !290, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !80)
!290 = !DISubroutineType(types: !291)
!291 = !{null, !151, !7}
!292 = !DILocalVariable(name: "fifo", arg: 1, scope: !289, file: !9, line: 103, type: !151)
!293 = !DILocation(line: 103, column: 40, scope: !289)
!294 = !DILocalVariable(name: "stub", arg: 2, scope: !289, file: !9, line: 103, type: !7)
!295 = !DILocation(line: 103, column: 73, scope: !289)
!296 = !DILocation(line: 106, column: 2, scope: !289)
!297 = !DILocation(line: 107, column: 2, scope: !289)
!298 = !DILocation(line: 109, column: 2, scope: !289)
!299 = !DILocation(line: 109, column: 8, scope: !289)
!300 = !DILocation(line: 109, column: 13, scope: !289)
!301 = !DILocation(line: 110, column: 66, scope: !289)
!302 = !DILocation(line: 110, column: 50, scope: !289)
!303 = !DILocation(line: 110, column: 56, scope: !289)
!304 = !DILocation(line: 110, column: 64, scope: !289)
!305 = !DILocation(line: 110, column: 28, scope: !289)
!306 = !DILocation(line: 110, column: 34, scope: !289)
!307 = !DILocation(line: 110, column: 48, scope: !289)
!308 = !DILocation(line: 110, column: 15, scope: !289)
!309 = !DILocation(line: 110, column: 21, scope: !289)
!310 = !DILocation(line: 110, column: 26, scope: !289)
!311 = !DILocation(line: 110, column: 2, scope: !289)
!312 = !DILocation(line: 110, column: 8, scope: !289)
!313 = !DILocation(line: 110, column: 13, scope: !289)
!314 = !DILocation(line: 111, column: 2, scope: !289)
!315 = distinct !DISubprogram(name: "ck_fifo_spsc_deinit", scope: !9, file: !9, line: 115, type: !316, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !80)
!316 = !DISubroutineType(types: !317)
!317 = !{null, !151, !318}
!318 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!319 = !DILocalVariable(name: "fifo", arg: 1, scope: !315, file: !9, line: 115, type: !151)
!320 = !DILocation(line: 115, column: 42, scope: !315)
!321 = !DILocalVariable(name: "garbage", arg: 2, scope: !315, file: !9, line: 115, type: !318)
!322 = !DILocation(line: 115, column: 76, scope: !315)
!323 = !DILocation(line: 118, column: 13, scope: !315)
!324 = !DILocation(line: 118, column: 19, scope: !315)
!325 = !DILocation(line: 118, column: 3, scope: !315)
!326 = !DILocation(line: 118, column: 11, scope: !315)
!327 = !DILocation(line: 119, column: 15, scope: !315)
!328 = !DILocation(line: 119, column: 21, scope: !315)
!329 = !DILocation(line: 119, column: 26, scope: !315)
!330 = !DILocation(line: 119, column: 2, scope: !315)
!331 = !DILocation(line: 119, column: 8, scope: !315)
!332 = !DILocation(line: 119, column: 13, scope: !315)
!333 = !DILocation(line: 120, column: 2, scope: !315)
!334 = distinct !DISubprogram(name: "ck_pr_fence_store", scope: !335, file: !335, line: 117, type: !336, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!335 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!336 = !DISubroutineType(types: !337)
!337 = !{null}
!338 = !DILocation(line: 117, column: 1, scope: !334)
!339 = distinct !DISubprogram(name: "ck_pr_md_store_ptr", scope: !340, file: !340, line: 154, type: !341, scopeLine: 154, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !80)
!340 = !DIFile(filename: "ck/include/gcc/riscv64/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "12d84f448ebee465be3d55b54db43664")
!341 = !DISubroutineType(types: !342)
!342 = !{null, !5, !343}
!343 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !344, size: 64)
!344 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!345 = !DILocalVariable(name: "target", arg: 1, scope: !339, file: !340, line: 154, type: !5)
!346 = !DILocation(line: 154, column: 1, scope: !339)
!347 = !DILocalVariable(name: "val", arg: 2, scope: !339, file: !340, line: 154, type: !343)
!348 = !{i64 2147988672}
!349 = distinct !DISubprogram(name: "ck_pr_fence_strict_store", scope: !340, file: !340, line: 91, type: !336, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!350 = !DILocation(line: 91, column: 1, scope: !349)
!351 = !{i64 2147982201}
!352 = distinct !DISubprogram(name: "ck_pr_md_load_ptr", scope: !340, file: !340, line: 123, type: !353, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !80)
!353 = !DISubroutineType(types: !354)
!354 = !{!5, !343}
!355 = !DILocalVariable(name: "target", arg: 1, scope: !352, file: !340, line: 123, type: !343)
!356 = !DILocation(line: 123, column: 1, scope: !352)
!357 = !DILocalVariable(name: "r", scope: !352, file: !340, line: 123, type: !358)
!358 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!359 = !{i64 2147985064}
!360 = distinct !DISubprogram(name: "ck_spinlock_fas_init", scope: !51, file: !51, line: 47, type: !361, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !80)
!361 = !DISubroutineType(types: !362)
!362 = !{null, !363}
!363 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!364 = !DILocalVariable(name: "lock", arg: 1, scope: !360, file: !51, line: 47, type: !363)
!365 = !DILocation(line: 47, column: 46, scope: !360)
!366 = !DILocation(line: 50, column: 2, scope: !360)
!367 = !DILocation(line: 50, column: 8, scope: !360)
!368 = !DILocation(line: 50, column: 14, scope: !360)
!369 = !DILocation(line: 51, column: 2, scope: !360)
!370 = !DILocation(line: 52, column: 2, scope: !360)
!371 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !372, file: !372, line: 37, type: !336, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!372 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!373 = !DILocation(line: 40, column: 2, scope: !371)
!374 = !{i64 558628}
!375 = !DILocation(line: 41, column: 2, scope: !371)
