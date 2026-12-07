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
  call void @verification_loop_bound(i32 noundef 3), !dbg !175
    #dbg_declare(ptr %3, !176, !DIExpression(), !178)
  store i32 0, ptr %3, align 4, !dbg !178
  br label %6, !dbg !179

6:                                                ; preds = %15, %0
  %7 = load i32, ptr %3, align 4, !dbg !180
  %8 = icmp ult i32 %7, 2, !dbg !182
  br i1 %8, label %9, label %18, !dbg !183

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4, !dbg !184
  %11 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %10, !dbg !186
  %12 = load i32, ptr %3, align 4, !dbg !187
  %13 = inttoptr i32 %12 to ptr, !dbg !188
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #4, !dbg !189
  br label %15, !dbg !190

15:                                               ; preds = %9
  %16 = load i32, ptr %3, align 4, !dbg !191
  %17 = add i32 %16, 1, !dbg !191
  store i32 %17, ptr %3, align 4, !dbg !191
  br label %6, !dbg !192, !llvm.loop !193

18:                                               ; preds = %6
  call void @verification_loop_bound(i32 noundef 5), !dbg !196
    #dbg_declare(ptr %4, !197, !DIExpression(), !199)
  store i32 2, ptr %4, align 4, !dbg !199
  br label %19, !dbg !200

19:                                               ; preds = %28, %18
  %20 = load i32, ptr %4, align 4, !dbg !201
  %21 = icmp ult i32 %20, 4, !dbg !203
  br i1 %21, label %22, label %31, !dbg !204

22:                                               ; preds = %19
  %23 = load i32, ptr %4, align 4, !dbg !205
  %24 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %23, !dbg !207
  %25 = load i32, ptr %4, align 4, !dbg !208
  %26 = inttoptr i32 %25 to ptr, !dbg !209
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #4, !dbg !210
  br label %28, !dbg !211

28:                                               ; preds = %22
  %29 = load i32, ptr %4, align 4, !dbg !212
  %30 = add i32 %29, 1, !dbg !212
  store i32 %30, ptr %4, align 4, !dbg !212
  br label %19, !dbg !213, !llvm.loop !214

31:                                               ; preds = %19
  call void @post(), !dbg !216
  call void @verification_loop_bound(i32 noundef 5), !dbg !217
    #dbg_declare(ptr %5, !218, !DIExpression(), !220)
  store i32 0, ptr %5, align 4, !dbg !220
  br label %32, !dbg !221

32:                                               ; preds = %40, %31
  %33 = load i32, ptr %5, align 4, !dbg !222
  %34 = icmp ult i32 %33, 4, !dbg !224
  br i1 %34, label %35, label %43, !dbg !225

35:                                               ; preds = %32
  %36 = load i32, ptr %5, align 4, !dbg !226
  %37 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %36, !dbg !228
  %38 = load i32, ptr %37, align 4, !dbg !228
  %39 = call i32 @pthread_join(i32 noundef %38, ptr noundef null), !dbg !229
  br label %40, !dbg !230

40:                                               ; preds = %35
  %41 = load i32, ptr %5, align 4, !dbg !231
  %42 = add i32 %41, 1, !dbg !231
  store i32 %42, ptr %5, align 4, !dbg !231
  br label %32, !dbg !232, !llvm.loop !233

43:                                               ; preds = %32
  call void @check(), !dbg !235
  call void @fini(), !dbg !236
  ret i32 0, !dbg !237
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !238 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !240, !DIExpression(), !241)
  %3 = load i32, ptr %2, align 4, !dbg !242
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !243
  ret void, !dbg !244
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal ptr @writer(ptr noundef %0) #0 !dbg !245 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !248, !DIExpression(), !249)
    #dbg_declare(ptr %3, !250, !DIExpression(), !251)
  %4 = load ptr, ptr %2, align 4, !dbg !252
  %5 = ptrtoint ptr %4 to i32, !dbg !253
  store i32 %5, ptr %3, align 4, !dbg !251
  %6 = load i32, ptr %3, align 4, !dbg !254
  call void @writer_acquire(i32 noundef %6), !dbg !255
  %7 = load i32, ptr %3, align 4, !dbg !256
  call void @writer_cs(i32 noundef %7), !dbg !257
  %8 = load i32, ptr %3, align 4, !dbg !258
  call void @writer_release(i32 noundef %8), !dbg !259
  ret ptr null, !dbg !260
}

; Function Attrs: noinline nounwind optnone
define internal ptr @reader(ptr noundef %0) #0 !dbg !261 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !262, !DIExpression(), !263)
    #dbg_declare(ptr %3, !264, !DIExpression(), !265)
  %4 = load ptr, ptr %2, align 4, !dbg !266
  %5 = ptrtoint ptr %4 to i32, !dbg !267
  store i32 %5, ptr %3, align 4, !dbg !265
  %6 = load i32, ptr %3, align 4, !dbg !268
  call void @reader_acquire(i32 noundef %6), !dbg !269
  %7 = load i32, ptr %3, align 4, !dbg !270
  call void @reader_cs(i32 noundef %7), !dbg !271
  %8 = load i32, ptr %3, align 4, !dbg !272
  call void @reader_release(i32 noundef %8), !dbg !273
  ret ptr null, !dbg !274
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !275 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
    #dbg_declare(ptr %1, !276, !DIExpression(), !277)
  %3 = load i32, ptr @g_cs_x, align 4, !dbg !278
  store i32 %3, ptr %1, align 4, !dbg !277
    #dbg_declare(ptr %2, !279, !DIExpression(), !280)
  %4 = load i32, ptr @g_cs_y, align 4, !dbg !281
  store i32 %4, ptr %2, align 4, !dbg !280
  %5 = load i32, ptr %1, align 4, !dbg !282
  %6 = load i32, ptr %2, align 4, !dbg !282
  %7 = icmp eq i32 %5, %6, !dbg !282
  br i1 %7, label %8, label %9, !dbg !285

8:                                                ; preds = %0
  br label %10, !dbg !285

9:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 60, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !282
  unreachable, !dbg !282

10:                                               ; preds = %8
  %11 = load i32, ptr %1, align 4, !dbg !286
  %12 = icmp eq i32 %11, 2, !dbg !286
  br i1 %12, label %13, label %14, !dbg !289

13:                                               ; preds = %10
  br label %15, !dbg !289

14:                                               ; preds = %10
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 61, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !286
  unreachable, !dbg !286

15:                                               ; preds = %13
  br label %16, !dbg !290

16:                                               ; preds = %15
  br label %17, !dbg !291

17:                                               ; preds = %16
  %18 = load i32, ptr %1, align 4, !dbg !293
  br label %19, !dbg !293

19:                                               ; preds = %17
  %20 = load i32, ptr %2, align 4, !dbg !295
  br label %21, !dbg !295

21:                                               ; preds = %19
  br label %22, !dbg !297

22:                                               ; preds = %21
  br label %23, !dbg !295

23:                                               ; preds = %22
  br label %24, !dbg !293

24:                                               ; preds = %23
  br label %25, !dbg !291

25:                                               ; preds = %24
  ret void, !dbg !299
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !300 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !301, !DIExpression(), !302)
  call void @seqlock_acquire(ptr noundef @lock), !dbg !303
  %3 = load i32, ptr @g_cs_x, align 4, !dbg !304
  %4 = add i32 %3, 1, !dbg !304
  store i32 %4, ptr @g_cs_x, align 4, !dbg !304
  %5 = load i32, ptr @g_cs_y, align 4, !dbg !305
  %6 = add i32 %5, 1, !dbg !305
  store i32 %6, ptr @g_cs_y, align 4, !dbg !305
  call void @seqlock_release(ptr noundef @lock), !dbg !306
  br label %7, !dbg !307

7:                                                ; preds = %1
  br label %8, !dbg !308

8:                                                ; preds = %7
  %9 = load i32, ptr %2, align 4, !dbg !310
  br label %10, !dbg !310

10:                                               ; preds = %8
  br label %11, !dbg !312

11:                                               ; preds = %10
  br label %12, !dbg !310

12:                                               ; preds = %11
  br label %13, !dbg !308

13:                                               ; preds = %12
  ret void, !dbg !314
}

; Function Attrs: noinline nounwind optnone
define internal void @seqlock_acquire(ptr noundef %0) #0 !dbg !315 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !319, !DIExpression(), !320)
    #dbg_declare(ptr %3, !321, !DIExpression(), !323)
  store i32 0, ptr %3, align 4, !dbg !323
    #dbg_declare(ptr %4, !324, !DIExpression(), !325)
  store i32 0, ptr %4, align 4, !dbg !325
  br label %5, !dbg !326

5:                                                ; preds = %19, %1
  %6 = load ptr, ptr %2, align 4, !dbg !327
  %7 = call i32 @_seqlock_await_even(ptr noundef %6), !dbg !329
  store i32 %7, ptr %3, align 4, !dbg !330
  %8 = load ptr, ptr %2, align 4, !dbg !331
  %9 = getelementptr inbounds %struct.seqlock_s, ptr %8, i32 0, i32 0, !dbg !332
  %10 = load i32, ptr %3, align 4, !dbg !333
  %11 = load i32, ptr %3, align 4, !dbg !334
  %12 = add i32 %11, 1, !dbg !335
  %13 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %9, i32 noundef %10, i32 noundef %12), !dbg !336
  store i32 %13, ptr %4, align 4, !dbg !337
  %14 = load i32, ptr %4, align 4, !dbg !338
  %15 = load i32, ptr %3, align 4, !dbg !340
  %16 = icmp eq i32 %14, %15, !dbg !341
  br i1 %16, label %17, label %18, !dbg !342

17:                                               ; preds = %5
  br label %20, !dbg !343

18:                                               ; preds = %5
  br label %19, !dbg !345

19:                                               ; preds = %18
  br i1 true, label %5, label %20, !dbg !345, !llvm.loop !346

20:                                               ; preds = %19, %17
  call void @vatomic_fence_rel(), !dbg !348
  ret void, !dbg !349
}

; Function Attrs: noinline nounwind optnone
define internal void @seqlock_release(ptr noundef %0) #0 !dbg !350 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !351, !DIExpression(), !352)
    #dbg_declare(ptr %3, !353, !DIExpression(), !354)
  %4 = load ptr, ptr %2, align 4, !dbg !355
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !356
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !357
  store i32 %6, ptr %3, align 4, !dbg !354
  %7 = load i32, ptr %3, align 4, !dbg !358
  %8 = and i32 %7, 1, !dbg !358
  %9 = icmp eq i32 %8, 1, !dbg !358
  br i1 %9, label %10, label %11, !dbg !361

10:                                               ; preds = %1
  br label %12, !dbg !361

11:                                               ; preds = %1
  call void @__assert_fail(ptr noundef @.str.7, ptr noundef @.str.6, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.seqlock_release) #5, !dbg !358
  unreachable, !dbg !358

12:                                               ; preds = %10
  %13 = load ptr, ptr %2, align 4, !dbg !362
  %14 = getelementptr inbounds %struct.seqlock_s, ptr %13, i32 0, i32 0, !dbg !363
  %15 = load i32, ptr %3, align 4, !dbg !364
  %16 = add i32 %15, 1, !dbg !365
  call void @vatomic32_write_rel(ptr noundef %14, i32 noundef %16), !dbg !366
  ret void, !dbg !367
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !368 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !369, !DIExpression(), !370)
    #dbg_declare(ptr %3, !371, !DIExpression(), !372)
  store i32 0, ptr %3, align 4, !dbg !372
    #dbg_declare(ptr %4, !373, !DIExpression(), !374)
  store i32 0, ptr %4, align 4, !dbg !374
    #dbg_declare(ptr %5, !375, !DIExpression(), !376)
  store i32 0, ptr %5, align 4, !dbg !376
  br label %7, !dbg !377

7:                                                ; preds = %1
    #dbg_declare(ptr %6, !378, !DIExpression(), !382)
  call void @verification_loop_begin(), !dbg !382
  br label %8, !dbg !382

8:                                                ; preds = %12, %7
  call void @verification_spin_start(), !dbg !383
  %9 = call i32 @seqlock_rbegin(ptr noundef @lock), !dbg !386
  store i32 %9, ptr %5, align 4, !dbg !388
  %10 = load i32, ptr @g_cs_x, align 4, !dbg !389
  store i32 %10, ptr %3, align 4, !dbg !390
  %11 = load i32, ptr @g_cs_y, align 4, !dbg !391
  store i32 %11, ptr %4, align 4, !dbg !392
  br label %12, !dbg !393

12:                                               ; preds = %8
  %13 = load i32, ptr %5, align 4, !dbg !394
  %14 = call zeroext i1 @seqlock_rend(ptr noundef @lock, i32 noundef %13), !dbg !394
  %15 = xor i1 %14, true, !dbg !394
  %16 = zext i1 %15 to i8, !dbg !394
  store i8 %16, ptr %6, align 1, !dbg !394
  %17 = load i8, ptr %6, align 1, !dbg !394
  %18 = trunc i8 %17 to i1, !dbg !394
  %19 = xor i1 %18, true, !dbg !394
  %20 = zext i1 %19 to i32, !dbg !394
  call void @verification_spin_end(i32 noundef %20), !dbg !394
  %21 = load i8, ptr %6, align 1, !dbg !394
  %22 = trunc i8 %21 to i1, !dbg !394
  br i1 %22, label %8, label %23, !dbg !393, !llvm.loop !395

23:                                               ; preds = %12
  br label %24, !dbg !394

24:                                               ; preds = %23
  %25 = load i32, ptr %3, align 4, !dbg !396
  %26 = load i32, ptr %4, align 4, !dbg !396
  %27 = icmp eq i32 %25, %26, !dbg !396
  br i1 %27, label %28, label %29, !dbg !399

28:                                               ; preds = %24
  br label %30, !dbg !399

29:                                               ; preds = %24
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 50, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !396
  unreachable, !dbg !396

30:                                               ; preds = %28
  %31 = load i32, ptr %5, align 4, !dbg !400
  %32 = and i32 %31, 1, !dbg !400
  %33 = icmp eq i32 %32, 0, !dbg !400
  br i1 %33, label %34, label %35, !dbg !403

34:                                               ; preds = %30
  br label %36, !dbg !403

35:                                               ; preds = %30
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 51, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !400
  unreachable, !dbg !400

36:                                               ; preds = %34
  br label %37, !dbg !404

37:                                               ; preds = %36
  br label %38, !dbg !405

38:                                               ; preds = %37
  %39 = load i32, ptr %2, align 4, !dbg !407
  br label %40, !dbg !407

40:                                               ; preds = %38
  %41 = load i32, ptr %3, align 4, !dbg !409
  br label %42, !dbg !409

42:                                               ; preds = %40
  %43 = load i32, ptr %4, align 4, !dbg !411
  br label %44, !dbg !411

44:                                               ; preds = %42
  br label %45, !dbg !413

45:                                               ; preds = %44
  br label %46, !dbg !411

46:                                               ; preds = %45
  br label %47, !dbg !409

47:                                               ; preds = %46
  br label %48, !dbg !407

48:                                               ; preds = %47
  br label %49, !dbg !405

49:                                               ; preds = %48
  ret void, !dbg !415
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !416 {
  ret void, !dbg !417
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !418 {
  ret void, !dbg !419
}

; Function Attrs: noinline nounwind optnone
define internal i32 @seqlock_rbegin(ptr noundef %0) #0 !dbg !420 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !423, !DIExpression(), !424)
  %3 = load ptr, ptr %2, align 4, !dbg !425
  %4 = call i32 @_seqlock_await_even(ptr noundef %3), !dbg !426
  ret i32 %4, !dbg !427
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @seqlock_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !428 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !431, !DIExpression(), !432)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !433, !DIExpression(), !434)
  %5 = load i32, ptr %4, align 4, !dbg !435
  %6 = and i32 %5, 1, !dbg !435
  %7 = icmp eq i32 %6, 0, !dbg !435
  br i1 %7, label %8, label %9, !dbg !438

8:                                                ; preds = %2
  br label %10, !dbg !438

9:                                                ; preds = %2
  call void @__assert_fail(ptr noundef @.str.8, ptr noundef @.str.6, i32 noundef 156, ptr noundef @__PRETTY_FUNCTION__.seqlock_rend) #5, !dbg !435
  unreachable, !dbg !435

10:                                               ; preds = %8
  call void @vatomic_fence_acq(), !dbg !439
  %11 = load ptr, ptr %3, align 4, !dbg !440
  %12 = getelementptr inbounds %struct.seqlock_s, ptr %11, i32 0, i32 0, !dbg !441
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12), !dbg !442
  %14 = load i32, ptr %4, align 4, !dbg !443
  %15 = icmp eq i32 %13, %14, !dbg !444
  ret i1 %15, !dbg !445
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !446 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !449, !DIExpression(), !450)
  ret void, !dbg !451
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

declare void @__VERIFIER_loop_bound(i32 noundef) #2

; Function Attrs: noinline nounwind optnone
define internal i32 @_seqlock_await_even(ptr noundef %0) #0 !dbg !452 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !453, !DIExpression(), !454)
    #dbg_declare(ptr %3, !455, !DIExpression(), !456)
  %4 = load ptr, ptr %2, align 4, !dbg !457
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !458
  %6 = call i32 @vatomic32_read_acq(ptr noundef %5), !dbg !459
  store i32 %6, ptr %3, align 4, !dbg !456
  br label %7, !dbg !460

7:                                                ; preds = %11, %1
  %8 = load i32, ptr %3, align 4, !dbg !461
  %9 = and i32 %8, 1, !dbg !461
  %10 = icmp eq i32 %9, 1, !dbg !461
  br i1 %10, label %11, label %16, !dbg !460

11:                                               ; preds = %7
  %12 = load ptr, ptr %2, align 4, !dbg !462
  %13 = getelementptr inbounds %struct.seqlock_s, ptr %12, i32 0, i32 0, !dbg !464
  %14 = load i32, ptr %3, align 4, !dbg !465
  %15 = call i32 @vatomic32_await_neq_acq(ptr noundef %13, i32 noundef %14), !dbg !466
  store i32 %15, ptr %3, align 4, !dbg !467
  br label %7, !dbg !460, !llvm.loop !468

16:                                               ; preds = %7
  %17 = load i32, ptr %3, align 4, !dbg !470
  %18 = and i32 %17, 1, !dbg !470
  %19 = icmp eq i32 %18, 0, !dbg !470
  br i1 %19, label %20, label %21, !dbg !473

20:                                               ; preds = %16
  br label %22, !dbg !473

21:                                               ; preds = %16
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.6, i32 noundef 54, ptr noundef @__PRETTY_FUNCTION__._seqlock_await_even) #5, !dbg !470
  unreachable, !dbg !470

22:                                               ; preds = %20
  %23 = load i32, ptr %3, align 4, !dbg !474
  ret i32 %23, !dbg !475
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !476 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !481, !DIExpression(), !482)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !483, !DIExpression(), !484)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !485, !DIExpression(), !486)
    #dbg_declare(ptr %7, !487, !DIExpression(), !488)
  %10 = load i32, ptr %5, align 4, !dbg !489
  store i32 %10, ptr %7, align 4, !dbg !488
  call void asm sideeffect "", "~{memory}"() #4, !dbg !490, !srcloc !491
  %11 = load ptr, ptr %4, align 4, !dbg !492
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !493
  %13 = load i32, ptr %6, align 4, !dbg !494
  store i32 %13, ptr %8, align 4, !dbg !495
  %14 = load i32, ptr %7, align 4, !dbg !495
  %15 = load i32, ptr %8, align 4, !dbg !495
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !495
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !495
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !495
  br i1 %18, label %20, label %19, !dbg !495

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !495
  br label %20, !dbg !495

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !495
  store i8 %21, ptr %9, align 1, !dbg !495
  %22 = load i8, ptr %9, align 1, !dbg !495
  %23 = trunc i8 %22 to i1, !dbg !495
  call void asm sideeffect "", "~{memory}"() #4, !dbg !496, !srcloc !497
  %24 = load i32, ptr %7, align 4, !dbg !498
  ret i32 %24, !dbg !499
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_rel() #0 !dbg !500 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !501, !srcloc !502
  fence release, !dbg !503
  call void asm sideeffect "", "~{memory}"() #4, !dbg !504, !srcloc !505
  ret void, !dbg !506
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !507 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !510, !DIExpression(), !511)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !512, !srcloc !513
    #dbg_declare(ptr %3, !514, !DIExpression(), !515)
  %5 = load ptr, ptr %2, align 4, !dbg !516
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !517
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !518
  store i32 %7, ptr %4, align 4, !dbg !518
  %8 = load i32, ptr %4, align 4, !dbg !518
  store i32 %8, ptr %3, align 4, !dbg !515
  call void asm sideeffect "", "~{memory}"() #4, !dbg !519, !srcloc !520
  %9 = load i32, ptr %3, align 4, !dbg !521
  ret i32 %9, !dbg !522
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !523 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !527, !DIExpression(), !528)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !529, !DIExpression(), !530)
    #dbg_declare(ptr %5, !531, !DIExpression(), !532)
  store i32 0, ptr %5, align 4, !dbg !532
  call void @verification_loop_begin(), !dbg !533
  br label %6, !dbg !533

6:                                                ; preds = %20, %2
  call void @verification_spin_start(), !dbg !535
  %7 = load ptr, ptr %3, align 4, !dbg !535
  %8 = call i32 @vatomic32_read_acq(ptr noundef %7), !dbg !535
  store i32 %8, ptr %5, align 4, !dbg !535
  %9 = load i32, ptr %5, align 4, !dbg !535
  %10 = load i32, ptr %4, align 4, !dbg !535
  %11 = icmp eq i32 %9, %10, !dbg !535
  br i1 %11, label %12, label %13, !dbg !535

12:                                               ; preds = %6
  br label %14, !dbg !535

13:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !535
  br label %14, !dbg !535

14:                                               ; preds = %13, %12
  %15 = phi i32 [ 1, %12 ], [ 0, %13 ], !dbg !535
  %16 = icmp ne i32 %15, 0, !dbg !533
  br i1 %16, label %17, label %21, !dbg !533

17:                                               ; preds = %14
  br label %18, !dbg !537

18:                                               ; preds = %17
  br label %19, !dbg !539

19:                                               ; preds = %18
  br label %20, !dbg !541

20:                                               ; preds = %19
  call void @verification_spin_end(i32 noundef 0), !dbg !535
  br label %6, !dbg !535, !llvm.loop !542

21:                                               ; preds = %14
  %22 = load i32, ptr %5, align 4, !dbg !544
  ret i32 %22, !dbg !545
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !546 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !547, !DIExpression(), !548)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !549, !srcloc !550
    #dbg_declare(ptr %3, !551, !DIExpression(), !552)
  %5 = load ptr, ptr %2, align 4, !dbg !553
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !554
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !555
  store i32 %7, ptr %4, align 4, !dbg !555
  %8 = load i32, ptr %4, align 4, !dbg !555
  store i32 %8, ptr %3, align 4, !dbg !552
  call void asm sideeffect "", "~{memory}"() #4, !dbg !556, !srcloc !557
  %9 = load i32, ptr %3, align 4, !dbg !558
  ret i32 %9, !dbg !559
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !560 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !563, !DIExpression(), !564)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !565, !DIExpression(), !566)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !567, !srcloc !568
  %6 = load ptr, ptr %3, align 4, !dbg !569
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !570
  %8 = load i32, ptr %4, align 4, !dbg !571
  store i32 %8, ptr %5, align 4, !dbg !572
  %9 = load i32, ptr %5, align 4, !dbg !572
  store atomic i32 %9, ptr %7 release, align 4, !dbg !572
  call void asm sideeffect "", "~{memory}"() #4, !dbg !573, !srcloc !574
  ret void, !dbg !575
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_acq() #0 !dbg !576 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !577, !srcloc !578
  fence acquire, !dbg !579
  call void asm sideeffect "", "~{memory}"() #4, !dbg !580, !srcloc !581
  ret void, !dbg !582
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
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/seqlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "34f537d50c2126f6793a5191be89663a")
!4 = !{!5, !6, !13}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 35, baseType: !8)
!7 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 26, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !11, line: 42, baseType: !12)
!11 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 37, baseType: !14)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !15, line: 85, baseType: !12)
!15 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!16 = !{!0, !17, !24, !29, !35, !40, !42, !47, !49, !51, !53, !59, !64, !69, !74, !79, !84}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 50, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "libvsync/test/spinlock/seqlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "34f537d50c2126f6793a5191be89663a")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 56, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 7)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 50, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 304, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 38)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 50, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 208, elements: !33)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !{!34}
!34 = !DISubrange(count: 26)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !19, line: 51, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 136, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 17)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !19, line: 60, type: !20, isLocal: true, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !19, line: 60, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 128, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 16)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !19, line: 61, type: !20, isLocal: true, isDefinition: true)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 23, type: !6, isLocal: false, isDefinition: true)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 24, type: !6, isLocal: false, isDefinition: true)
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
!94 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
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
!106 = distinct !DISubprogram(name: "init", scope: !107, file: !107, line: 51, type: !108, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!107 = !DIFile(filename: "libvsync/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d7d8f55e1b64cc4a2490f8e77d8a3c50")
!108 = !DISubroutineType(types: !109)
!109 = !{null}
!110 = !DILocation(line: 53, column: 1, scope: !106)
!111 = distinct !DISubprogram(name: "post", scope: !107, file: !107, line: 60, type: !108, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!112 = !DILocation(line: 62, column: 1, scope: !111)
!113 = distinct !DISubprogram(name: "check", scope: !107, file: !107, line: 78, type: !108, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!114 = !DILocation(line: 80, column: 1, scope: !113)
!115 = distinct !DISubprogram(name: "writer_acquire", scope: !107, file: !107, line: 82, type: !116, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!116 = !DISubroutineType(types: !117)
!117 = !{null, !6}
!118 = !{}
!119 = !DILocalVariable(name: "tid", arg: 1, scope: !115, file: !107, line: 82, type: !6)
!120 = !DILocation(line: 82, column: 26, scope: !115)
!121 = !DILocation(line: 84, column: 5, scope: !115)
!122 = !DILocation(line: 84, column: 5, scope: !123)
!123 = distinct !DILexicalBlock(scope: !115, file: !107, line: 84, column: 5)
!124 = !DILocation(line: 84, column: 5, scope: !125)
!125 = distinct !DILexicalBlock(scope: !123, file: !107, line: 84, column: 5)
!126 = !DILocation(line: 84, column: 5, scope: !127)
!127 = distinct !DILexicalBlock(scope: !125, file: !107, line: 84, column: 5)
!128 = !DILocation(line: 85, column: 1, scope: !115)
!129 = distinct !DISubprogram(name: "writer_release", scope: !107, file: !107, line: 87, type: !116, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!130 = !DILocalVariable(name: "tid", arg: 1, scope: !129, file: !107, line: 87, type: !6)
!131 = !DILocation(line: 87, column: 26, scope: !129)
!132 = !DILocation(line: 89, column: 5, scope: !129)
!133 = !DILocation(line: 89, column: 5, scope: !134)
!134 = distinct !DILexicalBlock(scope: !129, file: !107, line: 89, column: 5)
!135 = !DILocation(line: 89, column: 5, scope: !136)
!136 = distinct !DILexicalBlock(scope: !134, file: !107, line: 89, column: 5)
!137 = !DILocation(line: 89, column: 5, scope: !138)
!138 = distinct !DILexicalBlock(scope: !136, file: !107, line: 89, column: 5)
!139 = !DILocation(line: 90, column: 1, scope: !129)
!140 = distinct !DISubprogram(name: "reader_acquire", scope: !107, file: !107, line: 92, type: !116, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!141 = !DILocalVariable(name: "tid", arg: 1, scope: !140, file: !107, line: 92, type: !6)
!142 = !DILocation(line: 92, column: 26, scope: !140)
!143 = !DILocation(line: 94, column: 5, scope: !140)
!144 = !DILocation(line: 94, column: 5, scope: !145)
!145 = distinct !DILexicalBlock(scope: !140, file: !107, line: 94, column: 5)
!146 = !DILocation(line: 94, column: 5, scope: !147)
!147 = distinct !DILexicalBlock(scope: !145, file: !107, line: 94, column: 5)
!148 = !DILocation(line: 94, column: 5, scope: !149)
!149 = distinct !DILexicalBlock(scope: !147, file: !107, line: 94, column: 5)
!150 = !DILocation(line: 95, column: 1, scope: !140)
!151 = distinct !DISubprogram(name: "reader_release", scope: !107, file: !107, line: 97, type: !116, scopeLine: 98, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!152 = !DILocalVariable(name: "tid", arg: 1, scope: !151, file: !107, line: 97, type: !6)
!153 = !DILocation(line: 97, column: 26, scope: !151)
!154 = !DILocation(line: 99, column: 5, scope: !151)
!155 = !DILocation(line: 99, column: 5, scope: !156)
!156 = distinct !DILexicalBlock(scope: !151, file: !107, line: 99, column: 5)
!157 = !DILocation(line: 99, column: 5, scope: !158)
!158 = distinct !DILexicalBlock(scope: !156, file: !107, line: 99, column: 5)
!159 = !DILocation(line: 99, column: 5, scope: !160)
!160 = distinct !DILexicalBlock(scope: !158, file: !107, line: 99, column: 5)
!161 = !DILocation(line: 100, column: 1, scope: !151)
!162 = distinct !DISubprogram(name: "main", scope: !107, file: !107, line: 155, type: !163, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!163 = !DISubroutineType(types: !164)
!164 = !{!165}
!165 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!166 = !DILocalVariable(name: "t", scope: !162, file: !107, line: 157, type: !167)
!167 = !DICompositeType(tag: DW_TAG_array_type, baseType: !168, size: 128, elements: !171)
!168 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !169, line: 27, baseType: !170)
!169 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!170 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!171 = !{!172}
!172 = !DISubrange(count: 4)
!173 = !DILocation(line: 157, column: 15, scope: !162)
!174 = !DILocation(line: 164, column: 5, scope: !162)
!175 = !DILocation(line: 166, column: 5, scope: !162)
!176 = !DILocalVariable(name: "i", scope: !177, file: !107, line: 167, type: !13)
!177 = distinct !DILexicalBlock(scope: !162, file: !107, line: 167, column: 5)
!178 = !DILocation(line: 167, column: 21, scope: !177)
!179 = !DILocation(line: 167, column: 10, scope: !177)
!180 = !DILocation(line: 167, column: 28, scope: !181)
!181 = distinct !DILexicalBlock(scope: !177, file: !107, line: 167, column: 5)
!182 = !DILocation(line: 167, column: 30, scope: !181)
!183 = !DILocation(line: 167, column: 5, scope: !177)
!184 = !DILocation(line: 168, column: 33, scope: !185)
!185 = distinct !DILexicalBlock(scope: !181, file: !107, line: 167, column: 47)
!186 = !DILocation(line: 168, column: 31, scope: !185)
!187 = !DILocation(line: 168, column: 56, scope: !185)
!188 = !DILocation(line: 168, column: 48, scope: !185)
!189 = !DILocation(line: 168, column: 15, scope: !185)
!190 = !DILocation(line: 169, column: 5, scope: !185)
!191 = !DILocation(line: 167, column: 43, scope: !181)
!192 = !DILocation(line: 167, column: 5, scope: !181)
!193 = distinct !{!193, !183, !194, !195}
!194 = !DILocation(line: 169, column: 5, scope: !177)
!195 = !{!"llvm.loop.mustprogress"}
!196 = !DILocation(line: 171, column: 5, scope: !162)
!197 = !DILocalVariable(name: "i", scope: !198, file: !107, line: 172, type: !13)
!198 = distinct !DILexicalBlock(scope: !162, file: !107, line: 172, column: 5)
!199 = !DILocation(line: 172, column: 21, scope: !198)
!200 = !DILocation(line: 172, column: 10, scope: !198)
!201 = !DILocation(line: 172, column: 35, scope: !202)
!202 = distinct !DILexicalBlock(scope: !198, file: !107, line: 172, column: 5)
!203 = !DILocation(line: 172, column: 37, scope: !202)
!204 = !DILocation(line: 172, column: 5, scope: !198)
!205 = !DILocation(line: 173, column: 33, scope: !206)
!206 = distinct !DILexicalBlock(scope: !202, file: !107, line: 172, column: 54)
!207 = !DILocation(line: 173, column: 31, scope: !206)
!208 = !DILocation(line: 173, column: 56, scope: !206)
!209 = !DILocation(line: 173, column: 48, scope: !206)
!210 = !DILocation(line: 173, column: 15, scope: !206)
!211 = !DILocation(line: 174, column: 5, scope: !206)
!212 = !DILocation(line: 172, column: 50, scope: !202)
!213 = !DILocation(line: 172, column: 5, scope: !202)
!214 = distinct !{!214, !204, !215, !195}
!215 = !DILocation(line: 174, column: 5, scope: !198)
!216 = !DILocation(line: 176, column: 5, scope: !162)
!217 = !DILocation(line: 178, column: 5, scope: !162)
!218 = !DILocalVariable(name: "i", scope: !219, file: !107, line: 179, type: !13)
!219 = distinct !DILexicalBlock(scope: !162, file: !107, line: 179, column: 5)
!220 = !DILocation(line: 179, column: 21, scope: !219)
!221 = !DILocation(line: 179, column: 10, scope: !219)
!222 = !DILocation(line: 179, column: 28, scope: !223)
!223 = distinct !DILexicalBlock(scope: !219, file: !107, line: 179, column: 5)
!224 = !DILocation(line: 179, column: 30, scope: !223)
!225 = !DILocation(line: 179, column: 5, scope: !219)
!226 = !DILocation(line: 180, column: 30, scope: !227)
!227 = distinct !DILexicalBlock(scope: !223, file: !107, line: 179, column: 47)
!228 = !DILocation(line: 180, column: 28, scope: !227)
!229 = !DILocation(line: 180, column: 15, scope: !227)
!230 = !DILocation(line: 181, column: 5, scope: !227)
!231 = !DILocation(line: 179, column: 43, scope: !223)
!232 = !DILocation(line: 179, column: 5, scope: !223)
!233 = distinct !{!233, !225, !234, !195}
!234 = !DILocation(line: 181, column: 5, scope: !219)
!235 = !DILocation(line: 188, column: 5, scope: !162)
!236 = !DILocation(line: 189, column: 5, scope: !162)
!237 = !DILocation(line: 191, column: 5, scope: !162)
!238 = distinct !DISubprogram(name: "verification_loop_bound", scope: !239, file: !239, line: 79, type: !116, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!239 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!240 = !DILocalVariable(name: "bound", arg: 1, scope: !238, file: !239, line: 79, type: !6)
!241 = !DILocation(line: 79, column: 35, scope: !238)
!242 = !DILocation(line: 81, column: 27, scope: !238)
!243 = !DILocation(line: 81, column: 5, scope: !238)
!244 = !DILocation(line: 82, column: 1, scope: !238)
!245 = distinct !DISubprogram(name: "writer", scope: !107, file: !107, line: 134, type: !246, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!246 = !DISubroutineType(types: !247)
!247 = !{!5, !5}
!248 = !DILocalVariable(name: "arg", arg: 1, scope: !245, file: !107, line: 134, type: !5)
!249 = !DILocation(line: 134, column: 14, scope: !245)
!250 = !DILocalVariable(name: "tid", scope: !245, file: !107, line: 136, type: !6)
!251 = !DILocation(line: 136, column: 15, scope: !245)
!252 = !DILocation(line: 136, column: 44, scope: !245)
!253 = !DILocation(line: 136, column: 32, scope: !245)
!254 = !DILocation(line: 137, column: 20, scope: !245)
!255 = !DILocation(line: 137, column: 5, scope: !245)
!256 = !DILocation(line: 138, column: 15, scope: !245)
!257 = !DILocation(line: 138, column: 5, scope: !245)
!258 = !DILocation(line: 139, column: 20, scope: !245)
!259 = !DILocation(line: 139, column: 5, scope: !245)
!260 = !DILocation(line: 140, column: 5, scope: !245)
!261 = distinct !DISubprogram(name: "reader", scope: !107, file: !107, line: 144, type: !246, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!262 = !DILocalVariable(name: "arg", arg: 1, scope: !261, file: !107, line: 144, type: !5)
!263 = !DILocation(line: 144, column: 14, scope: !261)
!264 = !DILocalVariable(name: "tid", scope: !261, file: !107, line: 146, type: !6)
!265 = !DILocation(line: 146, column: 15, scope: !261)
!266 = !DILocation(line: 146, column: 44, scope: !261)
!267 = !DILocation(line: 146, column: 32, scope: !261)
!268 = !DILocation(line: 147, column: 20, scope: !261)
!269 = !DILocation(line: 147, column: 5, scope: !261)
!270 = !DILocation(line: 148, column: 15, scope: !261)
!271 = !DILocation(line: 148, column: 5, scope: !261)
!272 = !DILocation(line: 149, column: 20, scope: !261)
!273 = !DILocation(line: 149, column: 5, scope: !261)
!274 = !DILocation(line: 151, column: 5, scope: !261)
!275 = distinct !DISubprogram(name: "fini", scope: !19, file: !19, line: 56, type: !108, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!276 = !DILocalVariable(name: "x", scope: !275, file: !19, line: 58, type: !6)
!277 = !DILocation(line: 58, column: 15, scope: !275)
!278 = !DILocation(line: 58, column: 19, scope: !275)
!279 = !DILocalVariable(name: "y", scope: !275, file: !19, line: 59, type: !6)
!280 = !DILocation(line: 59, column: 15, scope: !275)
!281 = !DILocation(line: 59, column: 19, scope: !275)
!282 = !DILocation(line: 60, column: 5, scope: !283)
!283 = distinct !DILexicalBlock(scope: !284, file: !19, line: 60, column: 5)
!284 = distinct !DILexicalBlock(scope: !275, file: !19, line: 60, column: 5)
!285 = !DILocation(line: 60, column: 5, scope: !284)
!286 = !DILocation(line: 61, column: 5, scope: !287)
!287 = distinct !DILexicalBlock(scope: !288, file: !19, line: 61, column: 5)
!288 = distinct !DILexicalBlock(scope: !275, file: !19, line: 61, column: 5)
!289 = !DILocation(line: 61, column: 5, scope: !288)
!290 = !DILocation(line: 62, column: 5, scope: !275)
!291 = !DILocation(line: 62, column: 5, scope: !292)
!292 = distinct !DILexicalBlock(scope: !275, file: !19, line: 62, column: 5)
!293 = !DILocation(line: 62, column: 5, scope: !294)
!294 = distinct !DILexicalBlock(scope: !292, file: !19, line: 62, column: 5)
!295 = !DILocation(line: 62, column: 5, scope: !296)
!296 = distinct !DILexicalBlock(scope: !294, file: !19, line: 62, column: 5)
!297 = !DILocation(line: 62, column: 5, scope: !298)
!298 = distinct !DILexicalBlock(scope: !296, file: !19, line: 62, column: 5)
!299 = !DILocation(line: 63, column: 1, scope: !275)
!300 = distinct !DISubprogram(name: "writer_cs", scope: !19, file: !19, line: 27, type: !116, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!301 = !DILocalVariable(name: "tid", arg: 1, scope: !300, file: !19, line: 27, type: !6)
!302 = !DILocation(line: 27, column: 21, scope: !300)
!303 = !DILocation(line: 29, column: 5, scope: !300)
!304 = !DILocation(line: 30, column: 11, scope: !300)
!305 = !DILocation(line: 31, column: 11, scope: !300)
!306 = !DILocation(line: 32, column: 5, scope: !300)
!307 = !DILocation(line: 33, column: 5, scope: !300)
!308 = !DILocation(line: 33, column: 5, scope: !309)
!309 = distinct !DILexicalBlock(scope: !300, file: !19, line: 33, column: 5)
!310 = !DILocation(line: 33, column: 5, scope: !311)
!311 = distinct !DILexicalBlock(scope: !309, file: !19, line: 33, column: 5)
!312 = !DILocation(line: 33, column: 5, scope: !313)
!313 = distinct !DILexicalBlock(scope: !311, file: !19, line: 33, column: 5)
!314 = !DILocation(line: 34, column: 1, scope: !300)
!315 = distinct !DISubprogram(name: "seqlock_acquire", scope: !55, file: !55, line: 81, type: !316, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!316 = !DISubroutineType(types: !317)
!317 = !{null, !318}
!318 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !89, size: 32)
!319 = !DILocalVariable(name: "seq", arg: 1, scope: !315, file: !55, line: 81, type: !318)
!320 = !DILocation(line: 81, column: 28, scope: !315)
!321 = !DILocalVariable(name: "count", scope: !315, file: !55, line: 83, type: !322)
!322 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqvalue_t", file: !55, line: 28, baseType: !6)
!323 = !DILocation(line: 83, column: 16, scope: !315)
!324 = !DILocalVariable(name: "o_count", scope: !315, file: !55, line: 84, type: !322)
!325 = !DILocation(line: 84, column: 16, scope: !315)
!326 = !DILocation(line: 86, column: 5, scope: !315)
!327 = !DILocation(line: 88, column: 37, scope: !328)
!328 = distinct !DILexicalBlock(scope: !315, file: !55, line: 86, column: 8)
!329 = !DILocation(line: 88, column: 17, scope: !328)
!330 = !DILocation(line: 88, column: 15, scope: !328)
!331 = !DILocation(line: 91, column: 42, scope: !328)
!332 = !DILocation(line: 91, column: 47, scope: !328)
!333 = !DILocation(line: 91, column: 57, scope: !328)
!334 = !DILocation(line: 91, column: 64, scope: !328)
!335 = !DILocation(line: 91, column: 70, scope: !328)
!336 = !DILocation(line: 91, column: 19, scope: !328)
!337 = !DILocation(line: 91, column: 17, scope: !328)
!338 = !DILocation(line: 94, column: 13, scope: !339)
!339 = distinct !DILexicalBlock(scope: !328, file: !55, line: 94, column: 13)
!340 = !DILocation(line: 94, column: 24, scope: !339)
!341 = !DILocation(line: 94, column: 21, scope: !339)
!342 = !DILocation(line: 94, column: 13, scope: !328)
!343 = !DILocation(line: 95, column: 13, scope: !344)
!344 = distinct !DILexicalBlock(scope: !339, file: !55, line: 94, column: 31)
!345 = !DILocation(line: 97, column: 5, scope: !328)
!346 = distinct !{!346, !326, !347}
!347 = !DILocation(line: 97, column: 18, scope: !315)
!348 = !DILocation(line: 99, column: 5, scope: !315)
!349 = !DILocation(line: 100, column: 1, scope: !315)
!350 = distinct !DISubprogram(name: "seqlock_release", scope: !55, file: !55, line: 113, type: !316, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!351 = !DILocalVariable(name: "seq", arg: 1, scope: !350, file: !55, line: 113, type: !318)
!352 = !DILocation(line: 113, column: 28, scope: !350)
!353 = !DILocalVariable(name: "cur_val", scope: !350, file: !55, line: 117, type: !322)
!354 = !DILocation(line: 117, column: 16, scope: !350)
!355 = !DILocation(line: 117, column: 46, scope: !350)
!356 = !DILocation(line: 117, column: 51, scope: !350)
!357 = !DILocation(line: 117, column: 26, scope: !350)
!358 = !DILocation(line: 118, column: 5, scope: !359)
!359 = distinct !DILexicalBlock(scope: !360, file: !55, line: 118, column: 5)
!360 = distinct !DILexicalBlock(scope: !350, file: !55, line: 118, column: 5)
!361 = !DILocation(line: 118, column: 5, scope: !360)
!362 = !DILocation(line: 119, column: 26, scope: !350)
!363 = !DILocation(line: 119, column: 31, scope: !350)
!364 = !DILocation(line: 119, column: 41, scope: !350)
!365 = !DILocation(line: 119, column: 49, scope: !350)
!366 = !DILocation(line: 119, column: 5, scope: !350)
!367 = !DILocation(line: 122, column: 1, scope: !350)
!368 = distinct !DISubprogram(name: "reader_cs", scope: !19, file: !19, line: 37, type: !116, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !118)
!369 = !DILocalVariable(name: "tid", arg: 1, scope: !368, file: !19, line: 37, type: !6)
!370 = !DILocation(line: 37, column: 21, scope: !368)
!371 = !DILocalVariable(name: "a", scope: !368, file: !19, line: 39, type: !6)
!372 = !DILocation(line: 39, column: 15, scope: !368)
!373 = !DILocalVariable(name: "b", scope: !368, file: !19, line: 40, type: !6)
!374 = !DILocation(line: 40, column: 15, scope: !368)
!375 = !DILocalVariable(name: "s", scope: !368, file: !19, line: 41, type: !322)
!376 = !DILocation(line: 41, column: 16, scope: !368)
!377 = !DILocation(line: 43, column: 5, scope: !368)
!378 = !DILocalVariable(name: "__tmp", scope: !379, file: !19, line: 43, type: !380)
!379 = distinct !DILexicalBlock(scope: !368, file: !19, line: 43, column: 5)
!380 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 44, baseType: !381)
!381 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!382 = !DILocation(line: 43, column: 5, scope: !379)
!383 = !DILocation(line: 43, column: 5, scope: !384)
!384 = distinct !DILexicalBlock(scope: !385, file: !19, line: 43, column: 5)
!385 = distinct !DILexicalBlock(scope: !379, file: !19, line: 43, column: 5)
!386 = !DILocation(line: 44, column: 13, scope: !387)
!387 = distinct !DILexicalBlock(scope: !385, file: !19, line: 43, column: 14)
!388 = !DILocation(line: 44, column: 11, scope: !387)
!389 = !DILocation(line: 45, column: 13, scope: !387)
!390 = !DILocation(line: 45, column: 11, scope: !387)
!391 = !DILocation(line: 46, column: 13, scope: !387)
!392 = !DILocation(line: 46, column: 11, scope: !387)
!393 = !DILocation(line: 48, column: 5, scope: !385)
!394 = !DILocation(line: 48, column: 5, scope: !379)
!395 = distinct !{!395, !382, !394, !195}
!396 = !DILocation(line: 50, column: 5, scope: !397)
!397 = distinct !DILexicalBlock(scope: !398, file: !19, line: 50, column: 5)
!398 = distinct !DILexicalBlock(scope: !368, file: !19, line: 50, column: 5)
!399 = !DILocation(line: 50, column: 5, scope: !398)
!400 = !DILocation(line: 51, column: 5, scope: !401)
!401 = distinct !DILexicalBlock(scope: !402, file: !19, line: 51, column: 5)
!402 = distinct !DILexicalBlock(scope: !368, file: !19, line: 51, column: 5)
!403 = !DILocation(line: 51, column: 5, scope: !402)
!404 = !DILocation(line: 52, column: 5, scope: !368)
!405 = !DILocation(line: 52, column: 5, scope: !406)
!406 = distinct !DILexicalBlock(scope: !368, file: !19, line: 52, column: 5)
!407 = !DILocation(line: 52, column: 5, scope: !408)
!408 = distinct !DILexicalBlock(scope: !406, file: !19, line: 52, column: 5)
!409 = !DILocation(line: 52, column: 5, scope: !410)
!410 = distinct !DILexicalBlock(scope: !408, file: !19, line: 52, column: 5)
!411 = !DILocation(line: 52, column: 5, scope: !412)
!412 = distinct !DILexicalBlock(scope: !410, file: !19, line: 52, column: 5)
!413 = !DILocation(line: 52, column: 5, scope: !414)
!414 = distinct !DILexicalBlock(scope: !412, file: !19, line: 52, column: 5)
!415 = !DILocation(line: 53, column: 1, scope: !368)
!416 = distinct !DISubprogram(name: "verification_loop_begin", scope: !239, file: !239, line: 28, type: !108, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!417 = !DILocation(line: 31, column: 1, scope: !416)
!418 = distinct !DISubprogram(name: "verification_spin_start", scope: !239, file: !239, line: 33, type: !108, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!419 = !DILocation(line: 36, column: 1, scope: !418)
!420 = distinct !DISubprogram(name: "seqlock_rbegin", scope: !55, file: !55, line: 137, type: !421, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!421 = !DISubroutineType(types: !422)
!422 = !{!322, !318}
!423 = !DILocalVariable(name: "seq", arg: 1, scope: !420, file: !55, line: 137, type: !318)
!424 = !DILocation(line: 137, column: 27, scope: !420)
!425 = !DILocation(line: 139, column: 32, scope: !420)
!426 = !DILocation(line: 139, column: 12, scope: !420)
!427 = !DILocation(line: 139, column: 5, scope: !420)
!428 = distinct !DISubprogram(name: "seqlock_rend", scope: !55, file: !55, line: 154, type: !429, scopeLine: 155, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!429 = !DISubroutineType(types: !430)
!430 = !{!380, !318, !322}
!431 = !DILocalVariable(name: "seq", arg: 1, scope: !428, file: !55, line: 154, type: !318)
!432 = !DILocation(line: 154, column: 25, scope: !428)
!433 = !DILocalVariable(name: "sv", arg: 2, scope: !428, file: !55, line: 154, type: !322)
!434 = !DILocation(line: 154, column: 41, scope: !428)
!435 = !DILocation(line: 156, column: 5, scope: !436)
!436 = distinct !DILexicalBlock(scope: !437, file: !55, line: 156, column: 5)
!437 = distinct !DILexicalBlock(scope: !428, file: !55, line: 156, column: 5)
!438 = !DILocation(line: 156, column: 5, scope: !437)
!439 = !DILocation(line: 157, column: 5, scope: !428)
!440 = !DILocation(line: 160, column: 32, scope: !428)
!441 = !DILocation(line: 160, column: 37, scope: !428)
!442 = !DILocation(line: 160, column: 12, scope: !428)
!443 = !DILocation(line: 160, column: 50, scope: !428)
!444 = !DILocation(line: 160, column: 47, scope: !428)
!445 = !DILocation(line: 160, column: 5, scope: !428)
!446 = distinct !DISubprogram(name: "verification_spin_end", scope: !239, file: !239, line: 38, type: !447, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!447 = !DISubroutineType(types: !448)
!448 = !{null, !165}
!449 = !DILocalVariable(name: "v", arg: 1, scope: !446, file: !239, line: 38, type: !165)
!450 = !DILocation(line: 38, column: 27, scope: !446)
!451 = !DILocation(line: 41, column: 1, scope: !446)
!452 = distinct !DISubprogram(name: "_seqlock_await_even", scope: !55, file: !55, line: 48, type: !421, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!453 = !DILocalVariable(name: "seq", arg: 1, scope: !452, file: !55, line: 48, type: !318)
!454 = !DILocation(line: 48, column: 32, scope: !452)
!455 = !DILocalVariable(name: "count", scope: !452, file: !55, line: 50, type: !322)
!456 = !DILocation(line: 50, column: 16, scope: !452)
!457 = !DILocation(line: 50, column: 44, scope: !452)
!458 = !DILocation(line: 50, column: 49, scope: !452)
!459 = !DILocation(line: 50, column: 24, scope: !452)
!460 = !DILocation(line: 51, column: 5, scope: !452)
!461 = !DILocation(line: 51, column: 12, scope: !452)
!462 = !DILocation(line: 52, column: 42, scope: !463)
!463 = distinct !DILexicalBlock(scope: !452, file: !55, line: 51, column: 28)
!464 = !DILocation(line: 52, column: 47, scope: !463)
!465 = !DILocation(line: 52, column: 57, scope: !463)
!466 = !DILocation(line: 52, column: 17, scope: !463)
!467 = !DILocation(line: 52, column: 15, scope: !463)
!468 = distinct !{!468, !460, !469, !195}
!469 = !DILocation(line: 53, column: 5, scope: !452)
!470 = !DILocation(line: 54, column: 5, scope: !471)
!471 = distinct !DILexicalBlock(scope: !472, file: !55, line: 54, column: 5)
!472 = distinct !DILexicalBlock(scope: !452, file: !55, line: 54, column: 5)
!473 = !DILocation(line: 54, column: 5, scope: !472)
!474 = !DILocation(line: 55, column: 12, scope: !452)
!475 = !DILocation(line: 55, column: 5, scope: !452)
!476 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !477, file: !477, line: 1110, type: !478, scopeLine: 1111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!477 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!478 = !DISubroutineType(types: !479)
!479 = !{!6, !480, !6, !6}
!480 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 32)
!481 = !DILocalVariable(name: "a", arg: 1, scope: !476, file: !477, line: 1110, type: !480)
!482 = !DILocation(line: 1110, column: 36, scope: !476)
!483 = !DILocalVariable(name: "e", arg: 2, scope: !476, file: !477, line: 1110, type: !6)
!484 = !DILocation(line: 1110, column: 49, scope: !476)
!485 = !DILocalVariable(name: "v", arg: 3, scope: !476, file: !477, line: 1110, type: !6)
!486 = !DILocation(line: 1110, column: 62, scope: !476)
!487 = !DILocalVariable(name: "exp", scope: !476, file: !477, line: 1112, type: !6)
!488 = !DILocation(line: 1112, column: 15, scope: !476)
!489 = !DILocation(line: 1112, column: 32, scope: !476)
!490 = !DILocation(line: 1113, column: 5, scope: !476)
!491 = !{i64 2147947965}
!492 = !DILocation(line: 1114, column: 34, scope: !476)
!493 = !DILocation(line: 1114, column: 37, scope: !476)
!494 = !DILocation(line: 1114, column: 58, scope: !476)
!495 = !DILocation(line: 1114, column: 5, scope: !476)
!496 = !DILocation(line: 1117, column: 5, scope: !476)
!497 = !{i64 2147948019}
!498 = !DILocation(line: 1118, column: 12, scope: !476)
!499 = !DILocation(line: 1118, column: 5, scope: !476)
!500 = distinct !DISubprogram(name: "vatomic_fence_rel", scope: !477, file: !477, line: 49, type: !108, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!501 = !DILocation(line: 51, column: 5, scope: !500)
!502 = !{i64 2147942005}
!503 = !DILocation(line: 53, column: 5, scope: !500)
!504 = !DILocation(line: 55, column: 5, scope: !500)
!505 = !{i64 2147942051}
!506 = !DILocation(line: 56, column: 1, scope: !500)
!507 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !477, file: !477, line: 186, type: !508, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!508 = !DISubroutineType(types: !509)
!509 = !{!6, !480}
!510 = !DILocalVariable(name: "a", arg: 1, scope: !507, file: !477, line: 186, type: !480)
!511 = !DILocation(line: 186, column: 33, scope: !507)
!512 = !DILocation(line: 188, column: 5, scope: !507)
!513 = !{i64 2147942685}
!514 = !DILocalVariable(name: "tmp", scope: !507, file: !477, line: 189, type: !6)
!515 = !DILocation(line: 189, column: 15, scope: !507)
!516 = !DILocation(line: 190, column: 10, scope: !507)
!517 = !DILocation(line: 190, column: 13, scope: !507)
!518 = !DILocation(line: 189, column: 32, scope: !507)
!519 = !DILocation(line: 191, column: 5, scope: !507)
!520 = !{i64 2147942731}
!521 = !DILocation(line: 192, column: 12, scope: !507)
!522 = !DILocation(line: 192, column: 5, scope: !507)
!523 = distinct !DISubprogram(name: "vatomic32_await_neq_acq", scope: !524, file: !524, line: 4253, type: !525, scopeLine: 4254, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!524 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!525 = !DISubroutineType(types: !526)
!526 = !{!6, !480, !6}
!527 = !DILocalVariable(name: "a", arg: 1, scope: !523, file: !524, line: 4253, type: !480)
!528 = !DILocation(line: 4253, column: 38, scope: !523)
!529 = !DILocalVariable(name: "c", arg: 2, scope: !523, file: !524, line: 4253, type: !6)
!530 = !DILocation(line: 4253, column: 51, scope: !523)
!531 = !DILocalVariable(name: "cur", scope: !523, file: !524, line: 4255, type: !6)
!532 = !DILocation(line: 4255, column: 15, scope: !523)
!533 = !DILocation(line: 4256, column: 5, scope: !534)
!534 = distinct !DILexicalBlock(scope: !523, file: !524, line: 4256, column: 5)
!535 = !DILocation(line: 4256, column: 5, scope: !536)
!536 = distinct !DILexicalBlock(scope: !534, file: !524, line: 4256, column: 5)
!537 = !DILocation(line: 4257, column: 9, scope: !538)
!538 = distinct !DILexicalBlock(scope: !536, file: !524, line: 4256, column: 59)
!539 = !DILocation(line: 4257, column: 9, scope: !540)
!540 = distinct !DILexicalBlock(scope: !538, file: !524, line: 4257, column: 9)
!541 = !DILocation(line: 4258, column: 5, scope: !538)
!542 = distinct !{!542, !533, !543, !195}
!543 = !DILocation(line: 4258, column: 5, scope: !534)
!544 = !DILocation(line: 4259, column: 12, scope: !523)
!545 = !DILocation(line: 4259, column: 5, scope: !523)
!546 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !477, file: !477, line: 201, type: !508, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!547 = !DILocalVariable(name: "a", arg: 1, scope: !546, file: !477, line: 201, type: !480)
!548 = !DILocation(line: 201, column: 33, scope: !546)
!549 = !DILocation(line: 203, column: 5, scope: !546)
!550 = !{i64 2147942769}
!551 = !DILocalVariable(name: "tmp", scope: !546, file: !477, line: 204, type: !6)
!552 = !DILocation(line: 204, column: 15, scope: !546)
!553 = !DILocation(line: 205, column: 10, scope: !546)
!554 = !DILocation(line: 205, column: 13, scope: !546)
!555 = !DILocation(line: 204, column: 32, scope: !546)
!556 = !DILocation(line: 206, column: 5, scope: !546)
!557 = !{i64 2147942815}
!558 = !DILocation(line: 207, column: 12, scope: !546)
!559 = !DILocation(line: 207, column: 5, scope: !546)
!560 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !477, file: !477, line: 446, type: !561, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !118)
!561 = !DISubroutineType(types: !562)
!562 = !{null, !480, !6}
!563 = !DILocalVariable(name: "a", arg: 1, scope: !560, file: !477, line: 446, type: !480)
!564 = !DILocation(line: 446, column: 34, scope: !560)
!565 = !DILocalVariable(name: "v", arg: 2, scope: !560, file: !477, line: 446, type: !6)
!566 = !DILocation(line: 446, column: 47, scope: !560)
!567 = !DILocation(line: 448, column: 5, scope: !560)
!568 = !{i64 2147944197}
!569 = !DILocation(line: 449, column: 23, scope: !560)
!570 = !DILocation(line: 449, column: 26, scope: !560)
!571 = !DILocation(line: 449, column: 30, scope: !560)
!572 = !DILocation(line: 449, column: 5, scope: !560)
!573 = !DILocation(line: 450, column: 5, scope: !560)
!574 = !{i64 2147944243}
!575 = !DILocation(line: 451, column: 1, scope: !560)
!576 = distinct !DISubprogram(name: "vatomic_fence_acq", scope: !477, file: !477, line: 34, type: !108, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!577 = !DILocation(line: 36, column: 5, scope: !576)
!578 = !{i64 2147941921}
!579 = !DILocation(line: 38, column: 5, scope: !576)
!580 = !DILocation(line: 40, column: 5, scope: !576)
!581 = !{i64 2147941967}
!582 = !DILocation(line: 41, column: 1, scope: !576)
