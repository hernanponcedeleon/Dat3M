; ModuleID = 'benchmarks/ck/spsc_queue.c'
source_filename = "benchmarks/ck/spsc_queue.c"
target datalayout = "e-m:e-Fn32-i64:64-n32:64-S128-v256:256:256-v512:512:512"
target triple = "powerpc64le-unknown-linux-gnu"

%struct.ck_fifo_spsc = type { %struct.ck_spinlock_fas, ptr, [52 x i8], %struct.ck_spinlock_fas, ptr, ptr, ptr }
%struct.ck_spinlock_fas = type { i32 }
%struct.point_s = type { i32, i32 }
%struct.ck_fifo_spsc_entry = type { ptr, ptr }

@queue = dso_local global %struct.ck_fifo_spsc zeroinitializer, align 8, !dbg !0
@.str = private unnamed_addr constant [20 x i8] c"NULL point received\00", align 1, !dbg !22
@.str.1 = private unnamed_addr constant [39 x i8] c"point != NULL && \22NULL point received\22\00", align 1, !dbg !28
@.str.2 = private unnamed_addr constant [27 x i8] c"benchmarks/ck/spsc_queue.c\00", align 1, !dbg !33
@__PRETTY_FUNCTION__.consumer = private unnamed_addr constant [23 x i8] c"void *consumer(void *)\00", align 1, !dbg !38
@.str.3 = private unnamed_addr constant [21 x i8] c"point->x == point->y\00", align 1, !dbg !44
@.str.4 = private unnamed_addr constant [14 x i8] c"point->y == 1\00", align 1, !dbg !49

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @producer(ptr noundef %0) #0 !dbg !80 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !84, !DIExpression(), !85)
    #dbg_declare(ptr %3, !86, !DIExpression(), !89)
  store i32 0, ptr %3, align 4, !dbg !89
  br label %7, !dbg !90

7:                                                ; preds = %28, %1
  %8 = load i32, ptr %3, align 4, !dbg !91
  %9 = icmp slt i32 %8, 3, !dbg !93
  br i1 %9, label %10, label %31, !dbg !94

10:                                               ; preds = %7
    #dbg_declare(ptr %4, !95, !DIExpression(), !103)
  %11 = call noalias ptr @malloc(i64 noundef 8) #6, !dbg !104
  store ptr %11, ptr %4, align 8, !dbg !103
  %12 = load ptr, ptr %4, align 8, !dbg !105
  %13 = icmp eq ptr %12, null, !dbg !107
  br i1 %13, label %14, label %15, !dbg !108

14:                                               ; preds = %10
  call void @exit(i32 noundef signext 1) #7, !dbg !109
  unreachable, !dbg !109

15:                                               ; preds = %10
  %16 = load ptr, ptr %4, align 8, !dbg !111
  %17 = getelementptr inbounds %struct.point_s, ptr %16, i32 0, i32 0, !dbg !112
  store i32 1, ptr %17, align 4, !dbg !113
  %18 = load ptr, ptr %4, align 8, !dbg !114
  %19 = getelementptr inbounds %struct.point_s, ptr %18, i32 0, i32 1, !dbg !115
  store i32 1, ptr %19, align 4, !dbg !116
    #dbg_declare(ptr %5, !117, !DIExpression(), !120)
  %20 = call noalias ptr @malloc(i64 noundef 16) #6, !dbg !121
  store ptr %20, ptr %5, align 8, !dbg !120
  %21 = load ptr, ptr %5, align 8, !dbg !122
  %22 = icmp eq ptr %21, null, !dbg !124
  br i1 %22, label %23, label %25, !dbg !125

23:                                               ; preds = %15
  %24 = load ptr, ptr %4, align 8, !dbg !126
  call void @free(ptr noundef %24) #8, !dbg !128
  call void @exit(i32 noundef signext 1) #7, !dbg !129
  unreachable, !dbg !129

25:                                               ; preds = %15
  %26 = load ptr, ptr %5, align 8, !dbg !130
  %27 = load ptr, ptr %4, align 8, !dbg !131
  call void @ck_fifo_spsc_enqueue(ptr noundef @queue, ptr noundef %26, ptr noundef %27), !dbg !132
  br label %28, !dbg !133

28:                                               ; preds = %25
  %29 = load i32, ptr %3, align 4, !dbg !134
  %30 = add nsw i32 %29, 1, !dbg !134
  store i32 %30, ptr %3, align 4, !dbg !134
  br label %7, !dbg !135, !llvm.loop !136

31:                                               ; preds = %7
    #dbg_declare(ptr %6, !139, !DIExpression(), !140)
  %32 = call noalias ptr @malloc(i64 noundef 16) #6, !dbg !141
  store ptr %32, ptr %6, align 8, !dbg !140
  %33 = load ptr, ptr %6, align 8, !dbg !142
  %34 = icmp eq ptr %33, null, !dbg !144
  br i1 %34, label %35, label %36, !dbg !145

35:                                               ; preds = %31
  call void @exit(i32 noundef signext 1) #7, !dbg !146
  unreachable, !dbg !146

36:                                               ; preds = %31
  %37 = load ptr, ptr %6, align 8, !dbg !148
  call void @ck_fifo_spsc_enqueue(ptr noundef @queue, ptr noundef %37, ptr noundef null), !dbg !149
  ret ptr null, !dbg !150
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef signext) #2

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_fifo_spsc_enqueue(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !151 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !155, !DIExpression(), !156)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !157, !DIExpression(), !158)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !159, !DIExpression(), !160)
  %7 = load ptr, ptr %6, align 8, !dbg !161
  %8 = load ptr, ptr %5, align 8, !dbg !162
  %9 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %8, i32 0, i32 0, !dbg !163
  store ptr %7, ptr %9, align 8, !dbg !164
  %10 = load ptr, ptr %5, align 8, !dbg !165
  %11 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %10, i32 0, i32 1, !dbg !166
  store ptr null, ptr %11, align 8, !dbg !167
  call void @ck_pr_fence_store(), !dbg !168
  %12 = load ptr, ptr %4, align 8, !dbg !169
  %13 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %12, i32 0, i32 4, !dbg !169
  %14 = load ptr, ptr %13, align 8, !dbg !169
  %15 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %14, i32 0, i32 1, !dbg !169
  %16 = load ptr, ptr %5, align 8, !dbg !169
  call void @ck_pr_md_store_ptr(ptr noundef %15, ptr noundef %16), !dbg !169
  %17 = load ptr, ptr %5, align 8, !dbg !170
  %18 = load ptr, ptr %4, align 8, !dbg !171
  %19 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %18, i32 0, i32 4, !dbg !172
  store ptr %17, ptr %19, align 8, !dbg !173
  ret void, !dbg !174
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @consumer(ptr noundef %0) #0 !dbg !175 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i8, align 1
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !176, !DIExpression(), !177)
    #dbg_declare(ptr %3, !178, !DIExpression(), !179)
    #dbg_declare(ptr %4, !180, !DIExpression(), !182)
  store i32 0, ptr %4, align 4, !dbg !182
  br label %6, !dbg !183

6:                                                ; preds = %39, %1
  %7 = load i32, ptr %4, align 4, !dbg !184
  %8 = icmp slt i32 %7, 3, !dbg !186
  br i1 %8, label %9, label %42, !dbg !187

9:                                                ; preds = %6
    #dbg_declare(ptr %5, !188, !DIExpression(), !191)
  %10 = call zeroext i1 @ck_fifo_spsc_dequeue(ptr noundef @queue, ptr noundef %3), !dbg !192
  %11 = zext i1 %10 to i8, !dbg !191
  store i8 %11, ptr %5, align 1, !dbg !191
  %12 = load i8, ptr %5, align 1, !dbg !193
  %13 = trunc i8 %12 to i1, !dbg !193
  %14 = zext i1 %13 to i32, !dbg !193
  call void @__VERIFIER_assume(i32 noundef signext %14), !dbg !194
  %15 = load ptr, ptr %3, align 8, !dbg !195
  %16 = icmp ne ptr %15, null, !dbg !195
  br i1 %16, label %17, label %19, !dbg !195

17:                                               ; preds = %9
  br i1 true, label %18, label %19, !dbg !198

18:                                               ; preds = %17
  br label %20, !dbg !198

19:                                               ; preds = %17, %9
  call void @__assert_fail(ptr noundef @.str.1, ptr noundef @.str.2, i32 noundef zeroext 63, ptr noundef @__PRETTY_FUNCTION__.consumer) #9, !dbg !195
  unreachable, !dbg !195

20:                                               ; preds = %18
  %21 = load ptr, ptr %3, align 8, !dbg !199
  %22 = getelementptr inbounds %struct.point_s, ptr %21, i32 0, i32 0, !dbg !199
  %23 = load i32, ptr %22, align 4, !dbg !199
  %24 = load ptr, ptr %3, align 8, !dbg !199
  %25 = getelementptr inbounds %struct.point_s, ptr %24, i32 0, i32 1, !dbg !199
  %26 = load i32, ptr %25, align 4, !dbg !199
  %27 = icmp eq i32 %23, %26, !dbg !199
  br i1 %27, label %28, label %29, !dbg !202

28:                                               ; preds = %20
  br label %30, !dbg !202

29:                                               ; preds = %20
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.2, i32 noundef zeroext 64, ptr noundef @__PRETTY_FUNCTION__.consumer) #9, !dbg !199
  unreachable, !dbg !199

30:                                               ; preds = %28
  %31 = load ptr, ptr %3, align 8, !dbg !203
  %32 = getelementptr inbounds %struct.point_s, ptr %31, i32 0, i32 1, !dbg !203
  %33 = load i32, ptr %32, align 4, !dbg !203
  %34 = icmp eq i32 %33, 1, !dbg !203
  br i1 %34, label %35, label %36, !dbg !206

35:                                               ; preds = %30
  br label %37, !dbg !206

36:                                               ; preds = %30
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.2, i32 noundef zeroext 65, ptr noundef @__PRETTY_FUNCTION__.consumer) #9, !dbg !203
  unreachable, !dbg !203

37:                                               ; preds = %35
  %38 = load ptr, ptr %3, align 8, !dbg !207
  call void @free(ptr noundef %38) #8, !dbg !208
  br label %39, !dbg !209

39:                                               ; preds = %37
  %40 = load i32, ptr %4, align 4, !dbg !210
  %41 = add nsw i32 %40, 1, !dbg !210
  store i32 %41, ptr %4, align 4, !dbg !210
  br label %6, !dbg !211, !llvm.loop !212

42:                                               ; preds = %6
  ret ptr null, !dbg !214
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i1 @ck_fifo_spsc_dequeue(ptr noundef %0, ptr noundef %1) #0 !dbg !215 {
  %3 = alloca i1, align 1
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !218, !DIExpression(), !219)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !220, !DIExpression(), !221)
    #dbg_declare(ptr %6, !222, !DIExpression(), !223)
  %7 = load ptr, ptr %4, align 8, !dbg !224
  %8 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %7, i32 0, i32 1, !dbg !224
  %9 = load ptr, ptr %8, align 8, !dbg !224
  %10 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %9, i32 0, i32 1, !dbg !224
  %11 = call ptr @ck_pr_md_load_ptr(ptr noundef %10), !dbg !224
  store ptr %11, ptr %6, align 8, !dbg !225
  %12 = load ptr, ptr %6, align 8, !dbg !226
  %13 = icmp eq ptr %12, null, !dbg !228
  br i1 %13, label %14, label %15, !dbg !229

14:                                               ; preds = %2
  store i1 false, ptr %3, align 1, !dbg !230
  br label %23, !dbg !230

15:                                               ; preds = %2
  %16 = load ptr, ptr %5, align 8, !dbg !231
  %17 = load ptr, ptr %6, align 8, !dbg !231
  %18 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %17, i32 0, i32 0, !dbg !231
  %19 = load ptr, ptr %18, align 8, !dbg !231
  call void @ck_pr_md_store_ptr(ptr noundef %16, ptr noundef %19), !dbg !231
  call void @ck_pr_fence_store(), !dbg !232
  %20 = load ptr, ptr %4, align 8, !dbg !233
  %21 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %20, i32 0, i32 1, !dbg !233
  %22 = load ptr, ptr %6, align 8, !dbg !233
  call void @ck_pr_md_store_ptr(ptr noundef %21, ptr noundef %22), !dbg !233
  store i1 true, ptr %3, align 1, !dbg !234
  br label %23, !dbg !234

23:                                               ; preds = %15, %14
  %24 = load i1, ptr %3, align 1, !dbg !235
  ret i1 %24, !dbg !235
}

declare void @__VERIFIER_assume(i32 noundef signext) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef zeroext, ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define dso_local signext i32 @main() #0 !dbg !236 {
  %1 = alloca i32, align 4
  %2 = alloca [2 x i64], align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !239, !DIExpression(), !246)
    #dbg_declare(ptr %3, !247, !DIExpression(), !248)
  %6 = call noalias ptr @malloc(i64 noundef 16) #6, !dbg !249
  store ptr %6, ptr %3, align 8, !dbg !248
  %7 = load ptr, ptr %3, align 8, !dbg !250
  %8 = icmp eq ptr %7, null, !dbg !252
  br i1 %8, label %9, label %10, !dbg !253

9:                                                ; preds = %0
  call void @exit(i32 noundef signext 1) #7, !dbg !254
  unreachable, !dbg !254

10:                                               ; preds = %0
  %11 = load ptr, ptr %3, align 8, !dbg !256
  call void @ck_fifo_spsc_init(ptr noundef @queue, ptr noundef %11), !dbg !257
  %12 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 0, !dbg !258
  %13 = call signext i32 @pthread_create(ptr noundef %12, ptr noundef null, ptr noundef @producer, ptr noundef null) #8, !dbg !260
  %14 = icmp ne i32 %13, 0, !dbg !261
  br i1 %14, label %19, label %15, !dbg !262

15:                                               ; preds = %10
  %16 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 1, !dbg !263
  %17 = call signext i32 @pthread_create(ptr noundef %16, ptr noundef null, ptr noundef @consumer, ptr noundef null) #8, !dbg !264
  %18 = icmp ne i32 %17, 0, !dbg !265
  br i1 %18, label %19, label %20, !dbg !266

19:                                               ; preds = %15, %10
  call void @exit(i32 noundef signext 1) #7, !dbg !267
  unreachable, !dbg !267

20:                                               ; preds = %15
    #dbg_declare(ptr %4, !269, !DIExpression(), !271)
  store i32 0, ptr %4, align 4, !dbg !271
  br label %21, !dbg !272

21:                                               ; preds = %30, %20
  %22 = load i32, ptr %4, align 4, !dbg !273
  %23 = icmp slt i32 %22, 2, !dbg !275
  br i1 %23, label %24, label %33, !dbg !276

24:                                               ; preds = %21
  %25 = load i32, ptr %4, align 4, !dbg !277
  %26 = sext i32 %25 to i64, !dbg !279
  %27 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 %26, !dbg !279
  %28 = load i64, ptr %27, align 8, !dbg !279
  %29 = call signext i32 @pthread_join(i64 noundef %28, ptr noundef null), !dbg !280
  br label %30, !dbg !281

30:                                               ; preds = %24
  %31 = load i32, ptr %4, align 4, !dbg !282
  %32 = add nsw i32 %31, 1, !dbg !282
  store i32 %32, ptr %4, align 4, !dbg !282
  br label %21, !dbg !283, !llvm.loop !284

33:                                               ; preds = %21
    #dbg_declare(ptr %5, !286, !DIExpression(), !287)
  call void @ck_fifo_spsc_deinit(ptr noundef @queue, ptr noundef %5), !dbg !288
  %34 = load ptr, ptr %5, align 8, !dbg !289
  call void @free(ptr noundef %34) #8, !dbg !290
  ret i32 0, !dbg !291
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_fifo_spsc_init(ptr noundef %0, ptr noundef %1) #0 !dbg !292 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !295, !DIExpression(), !296)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !297, !DIExpression(), !298)
  %5 = load ptr, ptr %3, align 8, !dbg !299
  %6 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %5, i32 0, i32 0, !dbg !299
  call void @ck_spinlock_fas_init(ptr noundef %6), !dbg !299
  %7 = load ptr, ptr %3, align 8, !dbg !300
  %8 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %7, i32 0, i32 3, !dbg !300
  call void @ck_spinlock_fas_init(ptr noundef %8), !dbg !300
  %9 = load ptr, ptr %4, align 8, !dbg !301
  %10 = getelementptr inbounds %struct.ck_fifo_spsc_entry, ptr %9, i32 0, i32 1, !dbg !302
  store ptr null, ptr %10, align 8, !dbg !303
  %11 = load ptr, ptr %4, align 8, !dbg !304
  %12 = load ptr, ptr %3, align 8, !dbg !305
  %13 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %12, i32 0, i32 6, !dbg !306
  store ptr %11, ptr %13, align 8, !dbg !307
  %14 = load ptr, ptr %3, align 8, !dbg !308
  %15 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %14, i32 0, i32 5, !dbg !309
  store ptr %11, ptr %15, align 8, !dbg !310
  %16 = load ptr, ptr %3, align 8, !dbg !311
  %17 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %16, i32 0, i32 4, !dbg !312
  store ptr %11, ptr %17, align 8, !dbg !313
  %18 = load ptr, ptr %3, align 8, !dbg !314
  %19 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %18, i32 0, i32 1, !dbg !315
  store ptr %11, ptr %19, align 8, !dbg !316
  ret void, !dbg !317
}

; Function Attrs: nounwind
declare signext i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

declare signext i32 @pthread_join(i64 noundef, ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_fifo_spsc_deinit(ptr noundef %0, ptr noundef %1) #0 !dbg !318 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !322, !DIExpression(), !323)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !324, !DIExpression(), !325)
  %5 = load ptr, ptr %3, align 8, !dbg !326
  %6 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %5, i32 0, i32 6, !dbg !327
  %7 = load ptr, ptr %6, align 8, !dbg !327
  %8 = load ptr, ptr %4, align 8, !dbg !328
  store ptr %7, ptr %8, align 8, !dbg !329
  %9 = load ptr, ptr %3, align 8, !dbg !330
  %10 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %9, i32 0, i32 4, !dbg !331
  store ptr null, ptr %10, align 8, !dbg !332
  %11 = load ptr, ptr %3, align 8, !dbg !333
  %12 = getelementptr inbounds %struct.ck_fifo_spsc, ptr %11, i32 0, i32 1, !dbg !334
  store ptr null, ptr %12, align 8, !dbg !335
  ret void, !dbg !336
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_store() #0 !dbg !337 {
  call void @ck_pr_fence_strict_store(), !dbg !341
  ret void, !dbg !341
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_ptr(ptr noundef %0, ptr noundef %1) #0 !dbg !342 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !348, !DIExpression(), !349)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !350, !DIExpression(), !349)
  %5 = load ptr, ptr %3, align 8, !dbg !349
  %6 = load ptr, ptr %4, align 8, !dbg !349
  call void asm sideeffect "stw${0:U}${0:X} $1, $0", "=*m,r,~{memory}"(ptr elementtype(i32) %5, ptr %6) #8, !dbg !349, !srcloc !351
  ret void, !dbg !349
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_store() #0 !dbg !352 {
  call void asm sideeffect "sync", "~{memory}"() #8, !dbg !353, !srcloc !354
  ret void, !dbg !353
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_pr_md_load_ptr(ptr noundef %0) #0 !dbg !355 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !358, !DIExpression(), !359)
    #dbg_declare(ptr %3, !360, !DIExpression(), !359)
  %4 = load ptr, ptr %2, align 8, !dbg !359
  %5 = call ptr asm sideeffect "lwz${1:U}${1:X} $0, $1", "=r,*m,~{memory}"(ptr elementtype(i32) %4) #8, !dbg !359, !srcloc !361
  store ptr %5, ptr %3, align 8, !dbg !359
  %6 = load ptr, ptr %3, align 8, !dbg !359
  ret ptr %6, !dbg !359
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_fas_init(ptr noundef %0) #0 !dbg !362 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !366, !DIExpression(), !367)
  %3 = load ptr, ptr %2, align 8, !dbg !368
  %4 = getelementptr inbounds %struct.ck_spinlock_fas, ptr %3, i32 0, i32 0, !dbg !369
  store i32 0, ptr %4, align 4, !dbg !370
  call void @ck_pr_barrier(), !dbg !371
  ret void, !dbg !372
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_barrier() #0 !dbg !373 {
  call void asm sideeffect "", "~{memory}"() #8, !dbg !375, !srcloc !376
  ret void, !dbg !377
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #1 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #2 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #3 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #5 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { noreturn nounwind }
attributes #8 = { nounwind }
attributes #9 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!72, !73, !74, !75, !76, !77, !78}
!llvm.ident = !{!79}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "queue", scope: !2, file: !3, line: 21, type: !54, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !21, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/spsc_queue.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "7bec67ad4368bbed4d80bc0489a6ba84")
!4 = !{!5, !6, !7, !13, !19}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 26, baseType: !10)
!9 = !DIFile(filename: "/usr/powerpc64le-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !11, line: 42, baseType: !12)
!11 = !DIFile(filename: "/usr/powerpc64le-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_fifo_spsc_entry", file: !15, line: 39, size: 128, elements: !16)
!15 = !DIFile(filename: "ck/include/ck_fifo.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "252298fd696ccc816ddf53f92a49d2df")
!16 = !{!17, !18}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !14, file: !15, line: 40, baseType: !5, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !14, file: !15, line: 41, baseType: !13, size: 64, offset: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !8)
!21 = !{!22, !28, !33, !38, !44, !49, !0}
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !24, isLocal: true, isDefinition: true)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 160, elements: !26)
!25 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!26 = !{!27}
!27 = !DISubrange(count: 20)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !30, isLocal: true, isDefinition: true)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 312, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 39)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !35, isLocal: true, isDefinition: true)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 216, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 27)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !40, isLocal: true, isDefinition: true)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 184, elements: !42)
!41 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !25)
!42 = !{!43}
!43 = !DISubrange(count: 23)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(scope: null, file: !3, line: 64, type: !46, isLocal: true, isDefinition: true)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 168, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 21)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(scope: null, file: !3, line: 65, type: !51, isLocal: true, isDefinition: true)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 112, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 14)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_fifo_spsc_t", file: !15, line: 54, baseType: !55)
!55 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_fifo_spsc", file: !15, line: 45, size: 768, elements: !56)
!56 = !{!57, !63, !64, !68, !69, !70, !71}
!57 = !DIDerivedType(tag: DW_TAG_member, name: "m_head", scope: !55, file: !15, line: 46, baseType: !58, size: 32)
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_fas_t", file: !59, line: 42, baseType: !60)
!59 = !DIFile(filename: "ck/include/spinlock/fas.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "999805093e3ea65ae15690fa7c76e04b")
!60 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_fas", file: !59, line: 39, size: 32, elements: !61)
!61 = !{!62}
!62 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !60, file: !59, line: 40, baseType: !12, size: 32)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !55, file: !15, line: 47, baseType: !13, size: 64, offset: 64)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !55, file: !15, line: 48, baseType: !65, size: 416, offset: 128)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 416, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 52)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "m_tail", scope: !55, file: !15, line: 49, baseType: !58, size: 32, offset: 544)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !55, file: !15, line: 50, baseType: !13, size: 64, offset: 576)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "head_snapshot", scope: !55, file: !15, line: 51, baseType: !13, size: 64, offset: 640)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "garbage", scope: !55, file: !15, line: 52, baseType: !13, size: 64, offset: 704)
!72 = !{i32 7, !"Dwarf Version", i32 5}
!73 = !{i32 2, !"Debug Info Version", i32 3}
!74 = !{i32 1, !"wchar_size", i32 4}
!75 = !{i32 8, !"PIC Level", i32 2}
!76 = !{i32 7, !"PIE Level", i32 2}
!77 = !{i32 7, !"uwtable", i32 2}
!78 = !{i32 7, !"frame-pointer", i32 2}
!79 = !{!"Debian clang version 19.1.7 (3+b1)"}
!80 = distinct !DISubprogram(name: "producer", scope: !3, file: !3, line: 23, type: !81, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !83)
!81 = !DISubroutineType(types: !82)
!82 = !{!5, !5}
!83 = !{}
!84 = !DILocalVariable(name: "arg", arg: 1, scope: !80, file: !3, line: 23, type: !5)
!85 = !DILocation(line: 23, column: 22, scope: !80)
!86 = !DILocalVariable(name: "i", scope: !87, file: !3, line: 25, type: !88)
!87 = distinct !DILexicalBlock(scope: !80, file: !3, line: 25, column: 5)
!88 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!89 = !DILocation(line: 25, column: 14, scope: !87)
!90 = !DILocation(line: 25, column: 10, scope: !87)
!91 = !DILocation(line: 25, column: 21, scope: !92)
!92 = distinct !DILexicalBlock(scope: !87, file: !3, line: 25, column: 5)
!93 = !DILocation(line: 25, column: 23, scope: !92)
!94 = !DILocation(line: 25, column: 5, scope: !87)
!95 = !DILocalVariable(name: "point", scope: !96, file: !3, line: 27, type: !97)
!96 = distinct !DILexicalBlock(scope: !92, file: !3, line: 26, column: 5)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !98, size: 64)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "point_t", file: !3, line: 19, baseType: !99)
!99 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "point_s", file: !3, line: 15, size: 64, elements: !100)
!100 = !{!101, !102}
!101 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !99, file: !3, line: 17, baseType: !12, size: 32)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !99, file: !3, line: 18, baseType: !12, size: 32, offset: 32)
!103 = !DILocation(line: 27, column: 18, scope: !96)
!104 = !DILocation(line: 27, column: 26, scope: !96)
!105 = !DILocation(line: 28, column: 13, scope: !106)
!106 = distinct !DILexicalBlock(scope: !96, file: !3, line: 28, column: 13)
!107 = !DILocation(line: 28, column: 19, scope: !106)
!108 = !DILocation(line: 28, column: 13, scope: !96)
!109 = !DILocation(line: 30, column: 13, scope: !110)
!110 = distinct !DILexicalBlock(scope: !106, file: !3, line: 29, column: 9)
!111 = !DILocation(line: 33, column: 9, scope: !96)
!112 = !DILocation(line: 33, column: 16, scope: !96)
!113 = !DILocation(line: 33, column: 18, scope: !96)
!114 = !DILocation(line: 34, column: 9, scope: !96)
!115 = !DILocation(line: 34, column: 16, scope: !96)
!116 = !DILocation(line: 34, column: 18, scope: !96)
!117 = !DILocalVariable(name: "entry", scope: !96, file: !3, line: 36, type: !118)
!118 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !119, size: 64)
!119 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_fifo_spsc_entry_t", file: !15, line: 43, baseType: !14)
!120 = !DILocation(line: 36, column: 31, scope: !96)
!121 = !DILocation(line: 36, column: 39, scope: !96)
!122 = !DILocation(line: 37, column: 13, scope: !123)
!123 = distinct !DILexicalBlock(scope: !96, file: !3, line: 37, column: 13)
!124 = !DILocation(line: 37, column: 19, scope: !123)
!125 = !DILocation(line: 37, column: 13, scope: !96)
!126 = !DILocation(line: 39, column: 18, scope: !127)
!127 = distinct !DILexicalBlock(scope: !123, file: !3, line: 38, column: 9)
!128 = !DILocation(line: 39, column: 13, scope: !127)
!129 = !DILocation(line: 40, column: 13, scope: !127)
!130 = !DILocation(line: 43, column: 38, scope: !96)
!131 = !DILocation(line: 43, column: 45, scope: !96)
!132 = !DILocation(line: 43, column: 9, scope: !96)
!133 = !DILocation(line: 44, column: 5, scope: !96)
!134 = !DILocation(line: 25, column: 45, scope: !92)
!135 = !DILocation(line: 25, column: 5, scope: !92)
!136 = distinct !{!136, !94, !137, !138}
!137 = !DILocation(line: 44, column: 5, scope: !87)
!138 = !{!"llvm.loop.mustprogress"}
!139 = !DILocalVariable(name: "entry", scope: !80, file: !3, line: 46, type: !118)
!140 = !DILocation(line: 46, column: 27, scope: !80)
!141 = !DILocation(line: 46, column: 35, scope: !80)
!142 = !DILocation(line: 47, column: 9, scope: !143)
!143 = distinct !DILexicalBlock(scope: !80, file: !3, line: 47, column: 9)
!144 = !DILocation(line: 47, column: 15, scope: !143)
!145 = !DILocation(line: 47, column: 9, scope: !80)
!146 = !DILocation(line: 49, column: 9, scope: !147)
!147 = distinct !DILexicalBlock(scope: !143, file: !3, line: 48, column: 5)
!148 = !DILocation(line: 51, column: 34, scope: !80)
!149 = !DILocation(line: 51, column: 5, scope: !80)
!150 = !DILocation(line: 53, column: 5, scope: !80)
!151 = distinct !DISubprogram(name: "ck_fifo_spsc_enqueue", scope: !15, file: !15, line: 124, type: !152, scopeLine: 127, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !83)
!152 = !DISubroutineType(types: !153)
!153 = !{null, !154, !13, !5}
!154 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 64)
!155 = !DILocalVariable(name: "fifo", arg: 1, scope: !151, file: !15, line: 124, type: !154)
!156 = !DILocation(line: 124, column: 43, scope: !151)
!157 = !DILocalVariable(name: "entry", arg: 2, scope: !151, file: !15, line: 125, type: !13)
!158 = !DILocation(line: 125, column: 35, scope: !151)
!159 = !DILocalVariable(name: "value", arg: 3, scope: !151, file: !15, line: 126, type: !5)
!160 = !DILocation(line: 126, column: 14, scope: !151)
!161 = !DILocation(line: 129, column: 17, scope: !151)
!162 = !DILocation(line: 129, column: 2, scope: !151)
!163 = !DILocation(line: 129, column: 9, scope: !151)
!164 = !DILocation(line: 129, column: 15, scope: !151)
!165 = !DILocation(line: 130, column: 2, scope: !151)
!166 = !DILocation(line: 130, column: 9, scope: !151)
!167 = !DILocation(line: 130, column: 14, scope: !151)
!168 = !DILocation(line: 133, column: 2, scope: !151)
!169 = !DILocation(line: 134, column: 2, scope: !151)
!170 = !DILocation(line: 135, column: 15, scope: !151)
!171 = !DILocation(line: 135, column: 2, scope: !151)
!172 = !DILocation(line: 135, column: 8, scope: !151)
!173 = !DILocation(line: 135, column: 13, scope: !151)
!174 = !DILocation(line: 136, column: 2, scope: !151)
!175 = distinct !DISubprogram(name: "consumer", scope: !3, file: !3, line: 55, type: !81, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !83)
!176 = !DILocalVariable(name: "arg", arg: 1, scope: !175, file: !3, line: 55, type: !5)
!177 = !DILocation(line: 55, column: 22, scope: !175)
!178 = !DILocalVariable(name: "point", scope: !175, file: !3, line: 57, type: !97)
!179 = !DILocation(line: 57, column: 14, scope: !175)
!180 = !DILocalVariable(name: "i", scope: !181, file: !3, line: 59, type: !88)
!181 = distinct !DILexicalBlock(scope: !175, file: !3, line: 59, column: 5)
!182 = !DILocation(line: 59, column: 14, scope: !181)
!183 = !DILocation(line: 59, column: 10, scope: !181)
!184 = !DILocation(line: 59, column: 21, scope: !185)
!185 = distinct !DILexicalBlock(scope: !181, file: !3, line: 59, column: 5)
!186 = !DILocation(line: 59, column: 23, scope: !185)
!187 = !DILocation(line: 59, column: 5, scope: !181)
!188 = !DILocalVariable(name: "res", scope: !189, file: !3, line: 61, type: !190)
!189 = distinct !DILexicalBlock(scope: !185, file: !3, line: 60, column: 5)
!190 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!191 = !DILocation(line: 61, column: 14, scope: !189)
!192 = !DILocation(line: 61, column: 20, scope: !189)
!193 = !DILocation(line: 62, column: 27, scope: !189)
!194 = !DILocation(line: 62, column: 9, scope: !189)
!195 = !DILocation(line: 63, column: 9, scope: !196)
!196 = distinct !DILexicalBlock(scope: !197, file: !3, line: 63, column: 9)
!197 = distinct !DILexicalBlock(scope: !189, file: !3, line: 63, column: 9)
!198 = !DILocation(line: 63, column: 9, scope: !197)
!199 = !DILocation(line: 64, column: 9, scope: !200)
!200 = distinct !DILexicalBlock(scope: !201, file: !3, line: 64, column: 9)
!201 = distinct !DILexicalBlock(scope: !189, file: !3, line: 64, column: 9)
!202 = !DILocation(line: 64, column: 9, scope: !201)
!203 = !DILocation(line: 65, column: 9, scope: !204)
!204 = distinct !DILexicalBlock(scope: !205, file: !3, line: 65, column: 9)
!205 = distinct !DILexicalBlock(scope: !189, file: !3, line: 65, column: 9)
!206 = !DILocation(line: 65, column: 9, scope: !205)
!207 = !DILocation(line: 67, column: 14, scope: !189)
!208 = !DILocation(line: 67, column: 9, scope: !189)
!209 = !DILocation(line: 68, column: 5, scope: !189)
!210 = !DILocation(line: 59, column: 45, scope: !185)
!211 = !DILocation(line: 59, column: 5, scope: !185)
!212 = distinct !{!212, !187, !213, !138}
!213 = !DILocation(line: 68, column: 5, scope: !181)
!214 = !DILocation(line: 70, column: 5, scope: !175)
!215 = distinct !DISubprogram(name: "ck_fifo_spsc_dequeue", scope: !15, file: !15, line: 140, type: !216, scopeLine: 141, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !83)
!216 = !DISubroutineType(types: !217)
!217 = !{!190, !154, !5}
!218 = !DILocalVariable(name: "fifo", arg: 1, scope: !215, file: !15, line: 140, type: !154)
!219 = !DILocation(line: 140, column: 43, scope: !215)
!220 = !DILocalVariable(name: "value", arg: 2, scope: !215, file: !15, line: 140, type: !5)
!221 = !DILocation(line: 140, column: 55, scope: !215)
!222 = !DILocalVariable(name: "entry", scope: !215, file: !15, line: 142, type: !13)
!223 = !DILocation(line: 142, column: 29, scope: !215)
!224 = !DILocation(line: 149, column: 10, scope: !215)
!225 = !DILocation(line: 149, column: 8, scope: !215)
!226 = !DILocation(line: 150, column: 6, scope: !227)
!227 = distinct !DILexicalBlock(scope: !215, file: !15, line: 150, column: 6)
!228 = !DILocation(line: 150, column: 12, scope: !227)
!229 = !DILocation(line: 150, column: 6, scope: !215)
!230 = !DILocation(line: 151, column: 3, scope: !227)
!231 = !DILocation(line: 154, column: 2, scope: !215)
!232 = !DILocation(line: 155, column: 2, scope: !215)
!233 = !DILocation(line: 156, column: 2, scope: !215)
!234 = !DILocation(line: 157, column: 2, scope: !215)
!235 = !DILocation(line: 158, column: 1, scope: !215)
!236 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 73, type: !237, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !83)
!237 = !DISubroutineType(types: !238)
!238 = !{!88}
!239 = !DILocalVariable(name: "threads", scope: !236, file: !3, line: 75, type: !240)
!240 = !DICompositeType(tag: DW_TAG_array_type, baseType: !241, size: 128, elements: !244)
!241 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !242, line: 27, baseType: !243)
!242 = !DIFile(filename: "/usr/powerpc64le-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!243 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!244 = !{!245}
!245 = !DISubrange(count: 2)
!246 = !DILocation(line: 75, column: 15, scope: !236)
!247 = !DILocalVariable(name: "initial_entry", scope: !236, file: !3, line: 77, type: !118)
!248 = !DILocation(line: 77, column: 27, scope: !236)
!249 = !DILocation(line: 77, column: 43, scope: !236)
!250 = !DILocation(line: 78, column: 9, scope: !251)
!251 = distinct !DILexicalBlock(scope: !236, file: !3, line: 78, column: 9)
!252 = !DILocation(line: 78, column: 23, scope: !251)
!253 = !DILocation(line: 78, column: 9, scope: !236)
!254 = !DILocation(line: 80, column: 9, scope: !255)
!255 = distinct !DILexicalBlock(scope: !251, file: !3, line: 79, column: 5)
!256 = !DILocation(line: 82, column: 31, scope: !236)
!257 = !DILocation(line: 82, column: 5, scope: !236)
!258 = !DILocation(line: 84, column: 25, scope: !259)
!259 = distinct !DILexicalBlock(scope: !236, file: !3, line: 84, column: 9)
!260 = !DILocation(line: 84, column: 9, scope: !259)
!261 = !DILocation(line: 84, column: 59, scope: !259)
!262 = !DILocation(line: 84, column: 64, scope: !259)
!263 = !DILocation(line: 85, column: 25, scope: !259)
!264 = !DILocation(line: 85, column: 9, scope: !259)
!265 = !DILocation(line: 85, column: 59, scope: !259)
!266 = !DILocation(line: 84, column: 9, scope: !236)
!267 = !DILocation(line: 87, column: 9, scope: !268)
!268 = distinct !DILexicalBlock(scope: !259, file: !3, line: 86, column: 5)
!269 = !DILocalVariable(name: "i", scope: !270, file: !3, line: 90, type: !88)
!270 = distinct !DILexicalBlock(scope: !236, file: !3, line: 90, column: 5)
!271 = !DILocation(line: 90, column: 14, scope: !270)
!272 = !DILocation(line: 90, column: 10, scope: !270)
!273 = !DILocation(line: 90, column: 21, scope: !274)
!274 = distinct !DILexicalBlock(scope: !270, file: !3, line: 90, column: 5)
!275 = !DILocation(line: 90, column: 23, scope: !274)
!276 = !DILocation(line: 90, column: 5, scope: !270)
!277 = !DILocation(line: 92, column: 30, scope: !278)
!278 = distinct !DILexicalBlock(scope: !274, file: !3, line: 91, column: 5)
!279 = !DILocation(line: 92, column: 22, scope: !278)
!280 = !DILocation(line: 92, column: 9, scope: !278)
!281 = !DILocation(line: 93, column: 5, scope: !278)
!282 = !DILocation(line: 90, column: 36, scope: !274)
!283 = !DILocation(line: 90, column: 5, scope: !274)
!284 = distinct !{!284, !276, !285, !138}
!285 = !DILocation(line: 93, column: 5, scope: !270)
!286 = !DILocalVariable(name: "garbage", scope: !236, file: !3, line: 95, type: !118)
!287 = !DILocation(line: 95, column: 27, scope: !236)
!288 = !DILocation(line: 96, column: 5, scope: !236)
!289 = !DILocation(line: 97, column: 10, scope: !236)
!290 = !DILocation(line: 97, column: 5, scope: !236)
!291 = !DILocation(line: 99, column: 5, scope: !236)
!292 = distinct !DISubprogram(name: "ck_fifo_spsc_init", scope: !15, file: !15, line: 103, type: !293, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !83)
!293 = !DISubroutineType(types: !294)
!294 = !{null, !154, !13}
!295 = !DILocalVariable(name: "fifo", arg: 1, scope: !292, file: !15, line: 103, type: !154)
!296 = !DILocation(line: 103, column: 40, scope: !292)
!297 = !DILocalVariable(name: "stub", arg: 2, scope: !292, file: !15, line: 103, type: !13)
!298 = !DILocation(line: 103, column: 73, scope: !292)
!299 = !DILocation(line: 106, column: 2, scope: !292)
!300 = !DILocation(line: 107, column: 2, scope: !292)
!301 = !DILocation(line: 109, column: 2, scope: !292)
!302 = !DILocation(line: 109, column: 8, scope: !292)
!303 = !DILocation(line: 109, column: 13, scope: !292)
!304 = !DILocation(line: 110, column: 66, scope: !292)
!305 = !DILocation(line: 110, column: 50, scope: !292)
!306 = !DILocation(line: 110, column: 56, scope: !292)
!307 = !DILocation(line: 110, column: 64, scope: !292)
!308 = !DILocation(line: 110, column: 28, scope: !292)
!309 = !DILocation(line: 110, column: 34, scope: !292)
!310 = !DILocation(line: 110, column: 48, scope: !292)
!311 = !DILocation(line: 110, column: 15, scope: !292)
!312 = !DILocation(line: 110, column: 21, scope: !292)
!313 = !DILocation(line: 110, column: 26, scope: !292)
!314 = !DILocation(line: 110, column: 2, scope: !292)
!315 = !DILocation(line: 110, column: 8, scope: !292)
!316 = !DILocation(line: 110, column: 13, scope: !292)
!317 = !DILocation(line: 111, column: 2, scope: !292)
!318 = distinct !DISubprogram(name: "ck_fifo_spsc_deinit", scope: !15, file: !15, line: 115, type: !319, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !83)
!319 = !DISubroutineType(types: !320)
!320 = !{null, !154, !321}
!321 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!322 = !DILocalVariable(name: "fifo", arg: 1, scope: !318, file: !15, line: 115, type: !154)
!323 = !DILocation(line: 115, column: 42, scope: !318)
!324 = !DILocalVariable(name: "garbage", arg: 2, scope: !318, file: !15, line: 115, type: !321)
!325 = !DILocation(line: 115, column: 76, scope: !318)
!326 = !DILocation(line: 118, column: 13, scope: !318)
!327 = !DILocation(line: 118, column: 19, scope: !318)
!328 = !DILocation(line: 118, column: 3, scope: !318)
!329 = !DILocation(line: 118, column: 11, scope: !318)
!330 = !DILocation(line: 119, column: 15, scope: !318)
!331 = !DILocation(line: 119, column: 21, scope: !318)
!332 = !DILocation(line: 119, column: 26, scope: !318)
!333 = !DILocation(line: 119, column: 2, scope: !318)
!334 = !DILocation(line: 119, column: 8, scope: !318)
!335 = !DILocation(line: 119, column: 13, scope: !318)
!336 = !DILocation(line: 120, column: 2, scope: !318)
!337 = distinct !DISubprogram(name: "ck_pr_fence_store", scope: !338, file: !338, line: 117, type: !339, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!338 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!339 = !DISubroutineType(types: !340)
!340 = !{null}
!341 = !DILocation(line: 117, column: 1, scope: !337)
!342 = distinct !DISubprogram(name: "ck_pr_md_store_ptr", scope: !343, file: !343, line: 134, type: !344, scopeLine: 134, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !83)
!343 = !DIFile(filename: "ck/include/gcc/ppc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fa9350cbb5c8cc386a29ef93d7cb3fc7")
!344 = !DISubroutineType(types: !345)
!345 = !{null, !5, !346}
!346 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !347, size: 64)
!347 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!348 = !DILocalVariable(name: "target", arg: 1, scope: !342, file: !343, line: 134, type: !5)
!349 = !DILocation(line: 134, column: 1, scope: !342)
!350 = !DILocalVariable(name: "v", arg: 2, scope: !342, file: !343, line: 134, type: !346)
!351 = !{i64 2147979724}
!352 = distinct !DISubprogram(name: "ck_pr_fence_strict_store", scope: !343, file: !343, line: 81, type: !339, scopeLine: 81, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!353 = !DILocation(line: 81, column: 1, scope: !352)
!354 = !{i64 2147974464}
!355 = distinct !DISubprogram(name: "ck_pr_md_load_ptr", scope: !343, file: !343, line: 108, type: !356, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !83)
!356 = !DISubroutineType(types: !357)
!357 = !{!5, !346}
!358 = !DILocalVariable(name: "target", arg: 1, scope: !355, file: !343, line: 108, type: !346)
!359 = !DILocation(line: 108, column: 1, scope: !355)
!360 = !DILocalVariable(name: "r", scope: !355, file: !343, line: 108, type: !5)
!361 = !{i64 2147976633}
!362 = distinct !DISubprogram(name: "ck_spinlock_fas_init", scope: !59, file: !59, line: 47, type: !363, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !83)
!363 = !DISubroutineType(types: !364)
!364 = !{null, !365}
!365 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!366 = !DILocalVariable(name: "lock", arg: 1, scope: !362, file: !59, line: 47, type: !365)
!367 = !DILocation(line: 47, column: 46, scope: !362)
!368 = !DILocation(line: 50, column: 2, scope: !362)
!369 = !DILocation(line: 50, column: 8, scope: !362)
!370 = !DILocation(line: 50, column: 14, scope: !362)
!371 = !DILocation(line: 51, column: 2, scope: !362)
!372 = !DILocation(line: 52, column: 2, scope: !362)
!373 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !374, file: !374, line: 37, type: !339, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!374 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!375 = !DILocation(line: 40, column: 2, scope: !373)
!376 = !{i64 526955}
!377 = !DILocation(line: 41, column: 2, scope: !373)
