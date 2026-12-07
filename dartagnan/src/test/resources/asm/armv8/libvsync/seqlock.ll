; ModuleID = '/opt/libvsync/test/spinlock/seqlock.c'
source_filename = "/opt/libvsync/test/spinlock/seqlock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.seqlock_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@lock = dso_local global %struct.seqlock_s zeroinitializer, align 4, !dbg !0
@g_cs_x = dso_local global i32 0, align 4, !dbg !50
@g_cs_y = dso_local global i32 0, align 4, !dbg !52
@.str = private unnamed_addr constant [7 x i8] c"a == b\00", align 1, !dbg !18
@.str.1 = private unnamed_addr constant [38 x i8] c"/opt/libvsync/test/spinlock/seqlock.c\00", align 1, !dbg !25
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !30
@.str.2 = private unnamed_addr constant [17 x i8] c"(((s)&1U) == 0U)\00", align 1, !dbg !36
@.str.3 = private unnamed_addr constant [7 x i8] c"x == y\00", align 1, !dbg !41
@__PRETTY_FUNCTION__.fini = private unnamed_addr constant [16 x i8] c"void fini(void)\00", align 1, !dbg !43
@.str.4 = private unnamed_addr constant [7 x i8] c"x == 2\00", align 1, !dbg !48
@.str.5 = private unnamed_addr constant [21 x i8] c"(((count)&1U) == 0U)\00", align 1, !dbg !54
@.str.6 = private unnamed_addr constant [47 x i8] c"/opt/libvsync/include/vsync/spinlock/seqlock.h\00", align 1, !dbg !60
@__PRETTY_FUNCTION__._seqlock_await_even = private unnamed_addr constant [44 x i8] c"seqvalue_t _seqlock_await_even(seqlock_t *)\00", align 1, !dbg !65
@.str.7 = private unnamed_addr constant [27 x i8] c"(cur_val & 0x1UL) == 0x1UL\00", align 1, !dbg !70
@__PRETTY_FUNCTION__.seqlock_release = private unnamed_addr constant [34 x i8] c"void seqlock_release(seqlock_t *)\00", align 1, !dbg !75
@.str.8 = private unnamed_addr constant [18 x i8] c"(((sv)&1U) == 0U)\00", align 1, !dbg !80
@__PRETTY_FUNCTION__.seqlock_rend = private unnamed_addr constant [46 x i8] c"vbool_t seqlock_rend(seqlock_t *, seqvalue_t)\00", align 1, !dbg !85

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !107 {
  ret void, !dbg !111
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !112 {
  ret void, !dbg !113
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !114 {
  ret void, !dbg !115
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !116 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !120, !DIExpression(), !121)
  br label %3, !dbg !122

3:                                                ; preds = %1
  br label %4, !dbg !123

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !125
  br label %6, !dbg !125

6:                                                ; preds = %4
  br label %7, !dbg !127

7:                                                ; preds = %6
  br label %8, !dbg !125

8:                                                ; preds = %7
  br label %9, !dbg !123

9:                                                ; preds = %8
  ret void, !dbg !129
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !130 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !131, !DIExpression(), !132)
  br label %3, !dbg !133

3:                                                ; preds = %1
  br label %4, !dbg !134

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !136
  br label %6, !dbg !136

6:                                                ; preds = %4
  br label %7, !dbg !138

7:                                                ; preds = %6
  br label %8, !dbg !136

8:                                                ; preds = %7
  br label %9, !dbg !134

9:                                                ; preds = %8
  ret void, !dbg !140
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !141 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !142, !DIExpression(), !143)
  br label %3, !dbg !144

3:                                                ; preds = %1
  br label %4, !dbg !145

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !147
  br label %6, !dbg !147

6:                                                ; preds = %4
  br label %7, !dbg !149

7:                                                ; preds = %6
  br label %8, !dbg !147

8:                                                ; preds = %7
  br label %9, !dbg !145

9:                                                ; preds = %8
  ret void, !dbg !151
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !152 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !153, !DIExpression(), !154)
  br label %3, !dbg !155

3:                                                ; preds = %1
  br label %4, !dbg !156

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !158
  br label %6, !dbg !158

6:                                                ; preds = %4
  br label %7, !dbg !160

7:                                                ; preds = %6
  br label %8, !dbg !158

8:                                                ; preds = %7
  br label %9, !dbg !156

9:                                                ; preds = %8
  ret void, !dbg !162
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !163 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !167, !DIExpression(), !173)
  call void @init(), !dbg !174
  call void @verification_loop_bound(i32 noundef 3), !dbg !175
    #dbg_declare(ptr %3, !176, !DIExpression(), !178)
  store i64 0, ptr %3, align 8, !dbg !178
  br label %6, !dbg !179

6:                                                ; preds = %15, %0
  %7 = load i64, ptr %3, align 8, !dbg !180
  %8 = icmp ult i64 %7, 2, !dbg !182
  br i1 %8, label %9, label %18, !dbg !183

9:                                                ; preds = %6
  %10 = load i64, ptr %3, align 8, !dbg !184
  %11 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %10, !dbg !186
  %12 = load i64, ptr %3, align 8, !dbg !187
  %13 = inttoptr i64 %12 to ptr, !dbg !188
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #4, !dbg !189
  br label %15, !dbg !190

15:                                               ; preds = %9
  %16 = load i64, ptr %3, align 8, !dbg !191
  %17 = add i64 %16, 1, !dbg !191
  store i64 %17, ptr %3, align 8, !dbg !191
  br label %6, !dbg !192, !llvm.loop !193

18:                                               ; preds = %6
  call void @verification_loop_bound(i32 noundef 5), !dbg !196
    #dbg_declare(ptr %4, !197, !DIExpression(), !199)
  store i64 2, ptr %4, align 8, !dbg !199
  br label %19, !dbg !200

19:                                               ; preds = %28, %18
  %20 = load i64, ptr %4, align 8, !dbg !201
  %21 = icmp ult i64 %20, 4, !dbg !203
  br i1 %21, label %22, label %31, !dbg !204

22:                                               ; preds = %19
  %23 = load i64, ptr %4, align 8, !dbg !205
  %24 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %23, !dbg !207
  %25 = load i64, ptr %4, align 8, !dbg !208
  %26 = inttoptr i64 %25 to ptr, !dbg !209
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #4, !dbg !210
  br label %28, !dbg !211

28:                                               ; preds = %22
  %29 = load i64, ptr %4, align 8, !dbg !212
  %30 = add i64 %29, 1, !dbg !212
  store i64 %30, ptr %4, align 8, !dbg !212
  br label %19, !dbg !213, !llvm.loop !214

31:                                               ; preds = %19
  call void @post(), !dbg !216
  call void @verification_loop_bound(i32 noundef 5), !dbg !217
    #dbg_declare(ptr %5, !218, !DIExpression(), !220)
  store i64 0, ptr %5, align 8, !dbg !220
  br label %32, !dbg !221

32:                                               ; preds = %40, %31
  %33 = load i64, ptr %5, align 8, !dbg !222
  %34 = icmp ult i64 %33, 4, !dbg !224
  br i1 %34, label %35, label %43, !dbg !225

35:                                               ; preds = %32
  %36 = load i64, ptr %5, align 8, !dbg !226
  %37 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %36, !dbg !228
  %38 = load i64, ptr %37, align 8, !dbg !228
  %39 = call i32 @pthread_join(i64 noundef %38, ptr noundef null), !dbg !229
  br label %40, !dbg !230

40:                                               ; preds = %35
  %41 = load i64, ptr %5, align 8, !dbg !231
  %42 = add i64 %41, 1, !dbg !231
  store i64 %42, ptr %5, align 8, !dbg !231
  br label %32, !dbg !232, !llvm.loop !233

43:                                               ; preds = %32
  call void @check(), !dbg !235
  call void @fini(), !dbg !236
  ret i32 0, !dbg !237
}

; Function Attrs: noinline nounwind optnone uwtable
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

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @writer(ptr noundef %0) #0 !dbg !245 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !248, !DIExpression(), !249)
    #dbg_declare(ptr %3, !250, !DIExpression(), !251)
  %4 = load ptr, ptr %2, align 8, !dbg !252
  %5 = ptrtoint ptr %4 to i64, !dbg !253
  %6 = trunc i64 %5 to i32, !dbg !254
  store i32 %6, ptr %3, align 4, !dbg !251
  %7 = load i32, ptr %3, align 4, !dbg !255
  call void @writer_acquire(i32 noundef %7), !dbg !256
  %8 = load i32, ptr %3, align 4, !dbg !257
  call void @writer_cs(i32 noundef %8), !dbg !258
  %9 = load i32, ptr %3, align 4, !dbg !259
  call void @writer_release(i32 noundef %9), !dbg !260
  ret ptr null, !dbg !261
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @reader(ptr noundef %0) #0 !dbg !262 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !263, !DIExpression(), !264)
    #dbg_declare(ptr %3, !265, !DIExpression(), !266)
  %4 = load ptr, ptr %2, align 8, !dbg !267
  %5 = ptrtoint ptr %4 to i64, !dbg !268
  %6 = trunc i64 %5 to i32, !dbg !269
  store i32 %6, ptr %3, align 4, !dbg !266
  %7 = load i32, ptr %3, align 4, !dbg !270
  call void @reader_acquire(i32 noundef %7), !dbg !271
  %8 = load i32, ptr %3, align 4, !dbg !272
  call void @reader_cs(i32 noundef %8), !dbg !273
  %9 = load i32, ptr %3, align 4, !dbg !274
  call void @reader_release(i32 noundef %9), !dbg !275
  ret ptr null, !dbg !276
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !277 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
    #dbg_declare(ptr %1, !278, !DIExpression(), !279)
  %3 = load i32, ptr @g_cs_x, align 4, !dbg !280
  store i32 %3, ptr %1, align 4, !dbg !279
    #dbg_declare(ptr %2, !281, !DIExpression(), !282)
  %4 = load i32, ptr @g_cs_y, align 4, !dbg !283
  store i32 %4, ptr %2, align 4, !dbg !282
  %5 = load i32, ptr %1, align 4, !dbg !284
  %6 = load i32, ptr %2, align 4, !dbg !284
  %7 = icmp eq i32 %5, %6, !dbg !284
  br i1 %7, label %8, label %9, !dbg !287

8:                                                ; preds = %0
  br label %10, !dbg !287

9:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 60, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !284
  unreachable, !dbg !284

10:                                               ; preds = %8
  %11 = load i32, ptr %1, align 4, !dbg !288
  %12 = icmp eq i32 %11, 2, !dbg !288
  br i1 %12, label %13, label %14, !dbg !291

13:                                               ; preds = %10
  br label %15, !dbg !291

14:                                               ; preds = %10
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 61, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !288
  unreachable, !dbg !288

15:                                               ; preds = %13
  br label %16, !dbg !292

16:                                               ; preds = %15
  br label %17, !dbg !293

17:                                               ; preds = %16
  %18 = load i32, ptr %1, align 4, !dbg !295
  br label %19, !dbg !295

19:                                               ; preds = %17
  %20 = load i32, ptr %2, align 4, !dbg !297
  br label %21, !dbg !297

21:                                               ; preds = %19
  br label %22, !dbg !299

22:                                               ; preds = %21
  br label %23, !dbg !297

23:                                               ; preds = %22
  br label %24, !dbg !295

24:                                               ; preds = %23
  br label %25, !dbg !293

25:                                               ; preds = %24
  ret void, !dbg !301
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !302 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !303, !DIExpression(), !304)
  call void @seqlock_acquire(ptr noundef @lock), !dbg !305
  %3 = load i32, ptr @g_cs_x, align 4, !dbg !306
  %4 = add i32 %3, 1, !dbg !306
  store i32 %4, ptr @g_cs_x, align 4, !dbg !306
  %5 = load i32, ptr @g_cs_y, align 4, !dbg !307
  %6 = add i32 %5, 1, !dbg !307
  store i32 %6, ptr @g_cs_y, align 4, !dbg !307
  call void @seqlock_release(ptr noundef @lock), !dbg !308
  br label %7, !dbg !309

7:                                                ; preds = %1
  br label %8, !dbg !310

8:                                                ; preds = %7
  %9 = load i32, ptr %2, align 4, !dbg !312
  br label %10, !dbg !312

10:                                               ; preds = %8
  br label %11, !dbg !314

11:                                               ; preds = %10
  br label %12, !dbg !312

12:                                               ; preds = %11
  br label %13, !dbg !310

13:                                               ; preds = %12
  ret void, !dbg !316
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @seqlock_acquire(ptr noundef %0) #0 !dbg !317 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !321, !DIExpression(), !322)
    #dbg_declare(ptr %3, !323, !DIExpression(), !325)
  store i32 0, ptr %3, align 4, !dbg !325
    #dbg_declare(ptr %4, !326, !DIExpression(), !327)
  store i32 0, ptr %4, align 4, !dbg !327
  br label %5, !dbg !328

5:                                                ; preds = %19, %1
  %6 = load ptr, ptr %2, align 8, !dbg !329
  %7 = call i32 @_seqlock_await_even(ptr noundef %6), !dbg !331
  store i32 %7, ptr %3, align 4, !dbg !332
  %8 = load ptr, ptr %2, align 8, !dbg !333
  %9 = getelementptr inbounds %struct.seqlock_s, ptr %8, i32 0, i32 0, !dbg !334
  %10 = load i32, ptr %3, align 4, !dbg !335
  %11 = load i32, ptr %3, align 4, !dbg !336
  %12 = add i32 %11, 1, !dbg !337
  %13 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %9, i32 noundef %10, i32 noundef %12), !dbg !338
  store i32 %13, ptr %4, align 4, !dbg !339
  %14 = load i32, ptr %4, align 4, !dbg !340
  %15 = load i32, ptr %3, align 4, !dbg !342
  %16 = icmp eq i32 %14, %15, !dbg !343
  br i1 %16, label %17, label %18, !dbg !344

17:                                               ; preds = %5
  br label %20, !dbg !345

18:                                               ; preds = %5
  br label %19, !dbg !347

19:                                               ; preds = %18
  br i1 true, label %5, label %20, !dbg !347, !llvm.loop !348

20:                                               ; preds = %19, %17
  call void @vatomic_fence_rel(), !dbg !350
  ret void, !dbg !351
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @seqlock_release(ptr noundef %0) #0 !dbg !352 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !353, !DIExpression(), !354)
    #dbg_declare(ptr %3, !355, !DIExpression(), !356)
  %4 = load ptr, ptr %2, align 8, !dbg !357
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !358
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !359
  store i32 %6, ptr %3, align 4, !dbg !356
  %7 = load i32, ptr %3, align 4, !dbg !360
  %8 = zext i32 %7 to i64, !dbg !360
  %9 = and i64 %8, 1, !dbg !360
  %10 = icmp eq i64 %9, 1, !dbg !360
  br i1 %10, label %11, label %12, !dbg !363

11:                                               ; preds = %1
  br label %13, !dbg !363

12:                                               ; preds = %1
  call void @__assert_fail(ptr noundef @.str.7, ptr noundef @.str.6, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.seqlock_release) #5, !dbg !360
  unreachable, !dbg !360

13:                                               ; preds = %11
  %14 = load ptr, ptr %2, align 8, !dbg !364
  %15 = getelementptr inbounds %struct.seqlock_s, ptr %14, i32 0, i32 0, !dbg !365
  %16 = load i32, ptr %3, align 4, !dbg !366
  %17 = add i32 %16, 1, !dbg !367
  call void @vatomic32_write_rel(ptr noundef %15, i32 noundef %17), !dbg !368
  ret void, !dbg !369
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !370 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !371, !DIExpression(), !372)
    #dbg_declare(ptr %3, !373, !DIExpression(), !374)
  store i32 0, ptr %3, align 4, !dbg !374
    #dbg_declare(ptr %4, !375, !DIExpression(), !376)
  store i32 0, ptr %4, align 4, !dbg !376
    #dbg_declare(ptr %5, !377, !DIExpression(), !378)
  store i32 0, ptr %5, align 4, !dbg !378
  br label %7, !dbg !379

7:                                                ; preds = %1
    #dbg_declare(ptr %6, !380, !DIExpression(), !384)
  call void @verification_loop_begin(), !dbg !384
  br label %8, !dbg !384

8:                                                ; preds = %12, %7
  call void @verification_spin_start(), !dbg !385
  %9 = call i32 @seqlock_rbegin(ptr noundef @lock), !dbg !388
  store i32 %9, ptr %5, align 4, !dbg !390
  %10 = load i32, ptr @g_cs_x, align 4, !dbg !391
  store i32 %10, ptr %3, align 4, !dbg !392
  %11 = load i32, ptr @g_cs_y, align 4, !dbg !393
  store i32 %11, ptr %4, align 4, !dbg !394
  br label %12, !dbg !395

12:                                               ; preds = %8
  %13 = load i32, ptr %5, align 4, !dbg !396
  %14 = call i1 @seqlock_rend(ptr noundef @lock, i32 noundef %13), !dbg !396
  %15 = xor i1 %14, true, !dbg !396
  %16 = zext i1 %15 to i8, !dbg !396
  store i8 %16, ptr %6, align 1, !dbg !396
  %17 = load i8, ptr %6, align 1, !dbg !396
  %18 = trunc i8 %17 to i1, !dbg !396
  %19 = xor i1 %18, true, !dbg !396
  %20 = zext i1 %19 to i32, !dbg !396
  call void @verification_spin_end(i32 noundef %20), !dbg !396
  %21 = load i8, ptr %6, align 1, !dbg !396
  %22 = trunc i8 %21 to i1, !dbg !396
  br i1 %22, label %8, label %23, !dbg !395, !llvm.loop !397

23:                                               ; preds = %12
  br label %24, !dbg !396

24:                                               ; preds = %23
  %25 = load i32, ptr %3, align 4, !dbg !398
  %26 = load i32, ptr %4, align 4, !dbg !398
  %27 = icmp eq i32 %25, %26, !dbg !398
  br i1 %27, label %28, label %29, !dbg !401

28:                                               ; preds = %24
  br label %30, !dbg !401

29:                                               ; preds = %24
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 50, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !398
  unreachable, !dbg !398

30:                                               ; preds = %28
  %31 = load i32, ptr %5, align 4, !dbg !402
  %32 = and i32 %31, 1, !dbg !402
  %33 = icmp eq i32 %32, 0, !dbg !402
  br i1 %33, label %34, label %35, !dbg !405

34:                                               ; preds = %30
  br label %36, !dbg !405

35:                                               ; preds = %30
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 51, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !402
  unreachable, !dbg !402

36:                                               ; preds = %34
  br label %37, !dbg !406

37:                                               ; preds = %36
  br label %38, !dbg !407

38:                                               ; preds = %37
  %39 = load i32, ptr %2, align 4, !dbg !409
  br label %40, !dbg !409

40:                                               ; preds = %38
  %41 = load i32, ptr %3, align 4, !dbg !411
  br label %42, !dbg !411

42:                                               ; preds = %40
  %43 = load i32, ptr %4, align 4, !dbg !413
  br label %44, !dbg !413

44:                                               ; preds = %42
  br label %45, !dbg !415

45:                                               ; preds = %44
  br label %46, !dbg !413

46:                                               ; preds = %45
  br label %47, !dbg !411

47:                                               ; preds = %46
  br label %48, !dbg !409

48:                                               ; preds = %47
  br label %49, !dbg !407

49:                                               ; preds = %48
  ret void, !dbg !417
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_begin() #0 !dbg !418 {
  ret void, !dbg !419
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_start() #0 !dbg !420 {
  ret void, !dbg !421
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @seqlock_rbegin(ptr noundef %0) #0 !dbg !422 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !425, !DIExpression(), !426)
  %3 = load ptr, ptr %2, align 8, !dbg !427
  %4 = call i32 @_seqlock_await_even(ptr noundef %3), !dbg !428
  ret i32 %4, !dbg !429
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @seqlock_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !430 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !433, !DIExpression(), !434)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !435, !DIExpression(), !436)
  %5 = load i32, ptr %4, align 4, !dbg !437
  %6 = and i32 %5, 1, !dbg !437
  %7 = icmp eq i32 %6, 0, !dbg !437
  br i1 %7, label %8, label %9, !dbg !440

8:                                                ; preds = %2
  br label %10, !dbg !440

9:                                                ; preds = %2
  call void @__assert_fail(ptr noundef @.str.8, ptr noundef @.str.6, i32 noundef 156, ptr noundef @__PRETTY_FUNCTION__.seqlock_rend) #5, !dbg !437
  unreachable, !dbg !437

10:                                               ; preds = %8
  call void @vatomic_fence_acq(), !dbg !441
  %11 = load ptr, ptr %3, align 8, !dbg !442
  %12 = getelementptr inbounds %struct.seqlock_s, ptr %11, i32 0, i32 0, !dbg !443
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12), !dbg !444
  %14 = load i32, ptr %4, align 4, !dbg !445
  %15 = icmp eq i32 %13, %14, !dbg !446
  ret i1 %15, !dbg !447
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !448 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !451, !DIExpression(), !452)
  ret void, !dbg !453
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

declare void @__VERIFIER_loop_bound(i32 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @_seqlock_await_even(ptr noundef %0) #0 !dbg !454 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !455, !DIExpression(), !456)
    #dbg_declare(ptr %3, !457, !DIExpression(), !458)
  %4 = load ptr, ptr %2, align 8, !dbg !459
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !460
  %6 = call i32 @vatomic32_read_acq(ptr noundef %5), !dbg !461
  store i32 %6, ptr %3, align 4, !dbg !458
  br label %7, !dbg !462

7:                                                ; preds = %11, %1
  %8 = load i32, ptr %3, align 4, !dbg !463
  %9 = and i32 %8, 1, !dbg !463
  %10 = icmp eq i32 %9, 1, !dbg !463
  br i1 %10, label %11, label %16, !dbg !462

11:                                               ; preds = %7
  %12 = load ptr, ptr %2, align 8, !dbg !464
  %13 = getelementptr inbounds %struct.seqlock_s, ptr %12, i32 0, i32 0, !dbg !466
  %14 = load i32, ptr %3, align 4, !dbg !467
  %15 = call i32 @vatomic32_await_neq_acq(ptr noundef %13, i32 noundef %14), !dbg !468
  store i32 %15, ptr %3, align 4, !dbg !469
  br label %7, !dbg !462, !llvm.loop !470

16:                                               ; preds = %7
  %17 = load i32, ptr %3, align 4, !dbg !472
  %18 = and i32 %17, 1, !dbg !472
  %19 = icmp eq i32 %18, 0, !dbg !472
  br i1 %19, label %20, label %21, !dbg !475

20:                                               ; preds = %16
  br label %22, !dbg !475

21:                                               ; preds = %16
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.6, i32 noundef 54, ptr noundef @__PRETTY_FUNCTION__._seqlock_await_even) #5, !dbg !472
  unreachable, !dbg !472

22:                                               ; preds = %20
  %23 = load i32, ptr %3, align 4, !dbg !476
  ret i32 %23, !dbg !477
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !478 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !483, !DIExpression(), !484)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !485, !DIExpression(), !486)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !487, !DIExpression(), !488)
    #dbg_declare(ptr %7, !489, !DIExpression(), !490)
  %10 = load i32, ptr %5, align 4, !dbg !491
  store i32 %10, ptr %7, align 4, !dbg !490
  call void asm sideeffect "", "~{memory}"() #4, !dbg !492, !srcloc !493
  %11 = load ptr, ptr %4, align 8, !dbg !494
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !495
  %13 = load i32, ptr %6, align 4, !dbg !496
  store i32 %13, ptr %8, align 4, !dbg !497
  %14 = load i32, ptr %7, align 4, !dbg !497
  %15 = load i32, ptr %8, align 4, !dbg !497
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !497
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !497
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !497
  br i1 %18, label %20, label %19, !dbg !497

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !497
  br label %20, !dbg !497

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !497
  store i8 %21, ptr %9, align 1, !dbg !497
  %22 = load i8, ptr %9, align 1, !dbg !497
  %23 = trunc i8 %22 to i1, !dbg !497
  call void asm sideeffect "", "~{memory}"() #4, !dbg !498, !srcloc !499
  %24 = load i32, ptr %7, align 4, !dbg !500
  ret i32 %24, !dbg !501
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic_fence_rel() #0 !dbg !502 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !503, !srcloc !504
  fence release, !dbg !505
  call void asm sideeffect "", "~{memory}"() #4, !dbg !506, !srcloc !507
  ret void, !dbg !508
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !509 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !512, !DIExpression(), !513)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !514, !srcloc !515
    #dbg_declare(ptr %3, !516, !DIExpression(), !517)
  %5 = load ptr, ptr %2, align 8, !dbg !518
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !519
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !520
  store i32 %7, ptr %4, align 4, !dbg !520
  %8 = load i32, ptr %4, align 4, !dbg !520
  store i32 %8, ptr %3, align 4, !dbg !517
  call void asm sideeffect "", "~{memory}"() #4, !dbg !521, !srcloc !522
  %9 = load i32, ptr %3, align 4, !dbg !523
  ret i32 %9, !dbg !524
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_neq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !525 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !529, !DIExpression(), !530)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !531, !DIExpression(), !532)
    #dbg_declare(ptr %5, !533, !DIExpression(), !534)
  store i32 0, ptr %5, align 4, !dbg !534
  call void @verification_loop_begin(), !dbg !535
  br label %6, !dbg !535

6:                                                ; preds = %20, %2
  call void @verification_spin_start(), !dbg !537
  %7 = load ptr, ptr %3, align 8, !dbg !537
  %8 = call i32 @vatomic32_read_acq(ptr noundef %7), !dbg !537
  store i32 %8, ptr %5, align 4, !dbg !537
  %9 = load i32, ptr %5, align 4, !dbg !537
  %10 = load i32, ptr %4, align 4, !dbg !537
  %11 = icmp eq i32 %9, %10, !dbg !537
  br i1 %11, label %12, label %13, !dbg !537

12:                                               ; preds = %6
  br label %14, !dbg !537

13:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !537
  br label %14, !dbg !537

14:                                               ; preds = %13, %12
  %15 = phi i32 [ 1, %12 ], [ 0, %13 ], !dbg !537
  %16 = icmp ne i32 %15, 0, !dbg !535
  br i1 %16, label %17, label %21, !dbg !535

17:                                               ; preds = %14
  br label %18, !dbg !539

18:                                               ; preds = %17
  br label %19, !dbg !541

19:                                               ; preds = %18
  br label %20, !dbg !543

20:                                               ; preds = %19
  call void @verification_spin_end(i32 noundef 0), !dbg !537
  br label %6, !dbg !537, !llvm.loop !544

21:                                               ; preds = %14
  %22 = load i32, ptr %5, align 4, !dbg !546
  ret i32 %22, !dbg !547
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !548 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !549, !DIExpression(), !550)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !551, !srcloc !552
    #dbg_declare(ptr %3, !553, !DIExpression(), !554)
  %5 = load ptr, ptr %2, align 8, !dbg !555
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !556
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !557
  store i32 %7, ptr %4, align 4, !dbg !557
  %8 = load i32, ptr %4, align 4, !dbg !557
  store i32 %8, ptr %3, align 4, !dbg !554
  call void asm sideeffect "", "~{memory}"() #4, !dbg !558, !srcloc !559
  %9 = load i32, ptr %3, align 4, !dbg !560
  ret i32 %9, !dbg !561
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !562 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !565, !DIExpression(), !566)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !567, !DIExpression(), !568)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !569, !srcloc !570
  %6 = load ptr, ptr %3, align 8, !dbg !571
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !572
  %8 = load i32, ptr %4, align 4, !dbg !573
  store i32 %8, ptr %5, align 4, !dbg !574
  %9 = load i32, ptr %5, align 4, !dbg !574
  store atomic i32 %9, ptr %7 release, align 4, !dbg !574
  call void asm sideeffect "", "~{memory}"() #4, !dbg !575, !srcloc !576
  ret void, !dbg !577
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic_fence_acq() #0 !dbg !578 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !579, !srcloc !580
  fence acquire, !dbg !581
  call void asm sideeffect "", "~{memory}"() #4, !dbg !582, !srcloc !583
  ret void, !dbg !584
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { nounwind }
attributes #5 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!99, !100, !101, !102, !103, !104, !105}
!llvm.ident = !{!106}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !20, line: 16, type: !90, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !17, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/seqlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "34f537d50c2126f6793a5191be89663a")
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
!17 = !{!0, !18, !25, !30, !36, !41, !43, !48, !50, !52, !54, !60, !65, !70, !75, !80, !85}
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !20, line: 50, type: !21, isLocal: true, isDefinition: true)
!20 = !DIFile(filename: "libvsync/test/spinlock/seqlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "34f537d50c2126f6793a5191be89663a")
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 56, elements: !23)
!22 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 7)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !20, line: 50, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 304, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 38)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !20, line: 50, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 208, elements: !34)
!33 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!34 = !{!35}
!35 = !DISubrange(count: 26)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !20, line: 51, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 136, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 17)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !20, line: 60, type: !21, isLocal: true, isDefinition: true)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(scope: null, file: !20, line: 60, type: !45, isLocal: true, isDefinition: true)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 128, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 16)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !20, line: 61, type: !21, isLocal: true, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !20, line: 23, type: !6, isLocal: false, isDefinition: true)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !20, line: 24, type: !6, isLocal: false, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(scope: null, file: !56, line: 54, type: !57, isLocal: true, isDefinition: true)
!56 = !DIFile(filename: "libvsync/include/vsync/spinlock/seqlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e17cc65a7830dd6905be4bcf167f24d7")
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 168, elements: !58)
!58 = !{!59}
!59 = !DISubrange(count: 21)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(scope: null, file: !56, line: 54, type: !62, isLocal: true, isDefinition: true)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 376, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 47)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression())
!66 = distinct !DIGlobalVariable(scope: null, file: !56, line: 54, type: !67, isLocal: true, isDefinition: true)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 352, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 44)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !56, line: 118, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 216, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 27)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !56, line: 118, type: !77, isLocal: true, isDefinition: true)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 272, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 34)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !56, line: 156, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 144, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 18)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !56, line: 156, type: !87, isLocal: true, isDefinition: true)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 368, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 46)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqlock_t", file: !56, line: 33, baseType: !91)
!91 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seqlock_s", file: !56, line: 30, size: 32, elements: !92)
!92 = !{!93}
!93 = !DIDerivedType(tag: DW_TAG_member, name: "seqcount", scope: !91, file: !56, line: 32, baseType: !94, size: 32, align: 32)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !95, line: 35, baseType: !96)
!95 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!96 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !95, line: 33, size: 32, align: 32, elements: !97)
!97 = !{!98}
!98 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !96, file: !95, line: 34, baseType: !6, size: 32)
!99 = !{i32 7, !"Dwarf Version", i32 5}
!100 = !{i32 2, !"Debug Info Version", i32 3}
!101 = !{i32 1, !"wchar_size", i32 4}
!102 = !{i32 8, !"PIC Level", i32 2}
!103 = !{i32 7, !"PIE Level", i32 2}
!104 = !{i32 7, !"uwtable", i32 2}
!105 = !{i32 7, !"frame-pointer", i32 1}
!106 = !{!"Debian clang version 19.1.7 (3+b1)"}
!107 = distinct !DISubprogram(name: "init", scope: !108, file: !108, line: 51, type: !109, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!108 = !DIFile(filename: "libvsync/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d7d8f55e1b64cc4a2490f8e77d8a3c50")
!109 = !DISubroutineType(types: !110)
!110 = !{null}
!111 = !DILocation(line: 53, column: 1, scope: !107)
!112 = distinct !DISubprogram(name: "post", scope: !108, file: !108, line: 60, type: !109, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!113 = !DILocation(line: 62, column: 1, scope: !112)
!114 = distinct !DISubprogram(name: "check", scope: !108, file: !108, line: 78, type: !109, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!115 = !DILocation(line: 80, column: 1, scope: !114)
!116 = distinct !DISubprogram(name: "writer_acquire", scope: !108, file: !108, line: 82, type: !117, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!117 = !DISubroutineType(types: !118)
!118 = !{null, !6}
!119 = !{}
!120 = !DILocalVariable(name: "tid", arg: 1, scope: !116, file: !108, line: 82, type: !6)
!121 = !DILocation(line: 82, column: 26, scope: !116)
!122 = !DILocation(line: 84, column: 5, scope: !116)
!123 = !DILocation(line: 84, column: 5, scope: !124)
!124 = distinct !DILexicalBlock(scope: !116, file: !108, line: 84, column: 5)
!125 = !DILocation(line: 84, column: 5, scope: !126)
!126 = distinct !DILexicalBlock(scope: !124, file: !108, line: 84, column: 5)
!127 = !DILocation(line: 84, column: 5, scope: !128)
!128 = distinct !DILexicalBlock(scope: !126, file: !108, line: 84, column: 5)
!129 = !DILocation(line: 85, column: 1, scope: !116)
!130 = distinct !DISubprogram(name: "writer_release", scope: !108, file: !108, line: 87, type: !117, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!131 = !DILocalVariable(name: "tid", arg: 1, scope: !130, file: !108, line: 87, type: !6)
!132 = !DILocation(line: 87, column: 26, scope: !130)
!133 = !DILocation(line: 89, column: 5, scope: !130)
!134 = !DILocation(line: 89, column: 5, scope: !135)
!135 = distinct !DILexicalBlock(scope: !130, file: !108, line: 89, column: 5)
!136 = !DILocation(line: 89, column: 5, scope: !137)
!137 = distinct !DILexicalBlock(scope: !135, file: !108, line: 89, column: 5)
!138 = !DILocation(line: 89, column: 5, scope: !139)
!139 = distinct !DILexicalBlock(scope: !137, file: !108, line: 89, column: 5)
!140 = !DILocation(line: 90, column: 1, scope: !130)
!141 = distinct !DISubprogram(name: "reader_acquire", scope: !108, file: !108, line: 92, type: !117, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!142 = !DILocalVariable(name: "tid", arg: 1, scope: !141, file: !108, line: 92, type: !6)
!143 = !DILocation(line: 92, column: 26, scope: !141)
!144 = !DILocation(line: 94, column: 5, scope: !141)
!145 = !DILocation(line: 94, column: 5, scope: !146)
!146 = distinct !DILexicalBlock(scope: !141, file: !108, line: 94, column: 5)
!147 = !DILocation(line: 94, column: 5, scope: !148)
!148 = distinct !DILexicalBlock(scope: !146, file: !108, line: 94, column: 5)
!149 = !DILocation(line: 94, column: 5, scope: !150)
!150 = distinct !DILexicalBlock(scope: !148, file: !108, line: 94, column: 5)
!151 = !DILocation(line: 95, column: 1, scope: !141)
!152 = distinct !DISubprogram(name: "reader_release", scope: !108, file: !108, line: 97, type: !117, scopeLine: 98, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!153 = !DILocalVariable(name: "tid", arg: 1, scope: !152, file: !108, line: 97, type: !6)
!154 = !DILocation(line: 97, column: 26, scope: !152)
!155 = !DILocation(line: 99, column: 5, scope: !152)
!156 = !DILocation(line: 99, column: 5, scope: !157)
!157 = distinct !DILexicalBlock(scope: !152, file: !108, line: 99, column: 5)
!158 = !DILocation(line: 99, column: 5, scope: !159)
!159 = distinct !DILexicalBlock(scope: !157, file: !108, line: 99, column: 5)
!160 = !DILocation(line: 99, column: 5, scope: !161)
!161 = distinct !DILexicalBlock(scope: !159, file: !108, line: 99, column: 5)
!162 = !DILocation(line: 100, column: 1, scope: !152)
!163 = distinct !DISubprogram(name: "main", scope: !108, file: !108, line: 155, type: !164, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!164 = !DISubroutineType(types: !165)
!165 = !{!166}
!166 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!167 = !DILocalVariable(name: "t", scope: !163, file: !108, line: 157, type: !168)
!168 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 256, elements: !171)
!169 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !170, line: 27, baseType: !16)
!170 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!171 = !{!172}
!172 = !DISubrange(count: 4)
!173 = !DILocation(line: 157, column: 15, scope: !163)
!174 = !DILocation(line: 164, column: 5, scope: !163)
!175 = !DILocation(line: 166, column: 5, scope: !163)
!176 = !DILocalVariable(name: "i", scope: !177, file: !108, line: 167, type: !13)
!177 = distinct !DILexicalBlock(scope: !163, file: !108, line: 167, column: 5)
!178 = !DILocation(line: 167, column: 21, scope: !177)
!179 = !DILocation(line: 167, column: 10, scope: !177)
!180 = !DILocation(line: 167, column: 28, scope: !181)
!181 = distinct !DILexicalBlock(scope: !177, file: !108, line: 167, column: 5)
!182 = !DILocation(line: 167, column: 30, scope: !181)
!183 = !DILocation(line: 167, column: 5, scope: !177)
!184 = !DILocation(line: 168, column: 33, scope: !185)
!185 = distinct !DILexicalBlock(scope: !181, file: !108, line: 167, column: 47)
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
!196 = !DILocation(line: 171, column: 5, scope: !163)
!197 = !DILocalVariable(name: "i", scope: !198, file: !108, line: 172, type: !13)
!198 = distinct !DILexicalBlock(scope: !163, file: !108, line: 172, column: 5)
!199 = !DILocation(line: 172, column: 21, scope: !198)
!200 = !DILocation(line: 172, column: 10, scope: !198)
!201 = !DILocation(line: 172, column: 35, scope: !202)
!202 = distinct !DILexicalBlock(scope: !198, file: !108, line: 172, column: 5)
!203 = !DILocation(line: 172, column: 37, scope: !202)
!204 = !DILocation(line: 172, column: 5, scope: !198)
!205 = !DILocation(line: 173, column: 33, scope: !206)
!206 = distinct !DILexicalBlock(scope: !202, file: !108, line: 172, column: 54)
!207 = !DILocation(line: 173, column: 31, scope: !206)
!208 = !DILocation(line: 173, column: 56, scope: !206)
!209 = !DILocation(line: 173, column: 48, scope: !206)
!210 = !DILocation(line: 173, column: 15, scope: !206)
!211 = !DILocation(line: 174, column: 5, scope: !206)
!212 = !DILocation(line: 172, column: 50, scope: !202)
!213 = !DILocation(line: 172, column: 5, scope: !202)
!214 = distinct !{!214, !204, !215, !195}
!215 = !DILocation(line: 174, column: 5, scope: !198)
!216 = !DILocation(line: 176, column: 5, scope: !163)
!217 = !DILocation(line: 178, column: 5, scope: !163)
!218 = !DILocalVariable(name: "i", scope: !219, file: !108, line: 179, type: !13)
!219 = distinct !DILexicalBlock(scope: !163, file: !108, line: 179, column: 5)
!220 = !DILocation(line: 179, column: 21, scope: !219)
!221 = !DILocation(line: 179, column: 10, scope: !219)
!222 = !DILocation(line: 179, column: 28, scope: !223)
!223 = distinct !DILexicalBlock(scope: !219, file: !108, line: 179, column: 5)
!224 = !DILocation(line: 179, column: 30, scope: !223)
!225 = !DILocation(line: 179, column: 5, scope: !219)
!226 = !DILocation(line: 180, column: 30, scope: !227)
!227 = distinct !DILexicalBlock(scope: !223, file: !108, line: 179, column: 47)
!228 = !DILocation(line: 180, column: 28, scope: !227)
!229 = !DILocation(line: 180, column: 15, scope: !227)
!230 = !DILocation(line: 181, column: 5, scope: !227)
!231 = !DILocation(line: 179, column: 43, scope: !223)
!232 = !DILocation(line: 179, column: 5, scope: !223)
!233 = distinct !{!233, !225, !234, !195}
!234 = !DILocation(line: 181, column: 5, scope: !219)
!235 = !DILocation(line: 188, column: 5, scope: !163)
!236 = !DILocation(line: 189, column: 5, scope: !163)
!237 = !DILocation(line: 191, column: 5, scope: !163)
!238 = distinct !DISubprogram(name: "verification_loop_bound", scope: !239, file: !239, line: 79, type: !117, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!239 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!240 = !DILocalVariable(name: "bound", arg: 1, scope: !238, file: !239, line: 79, type: !6)
!241 = !DILocation(line: 79, column: 35, scope: !238)
!242 = !DILocation(line: 81, column: 27, scope: !238)
!243 = !DILocation(line: 81, column: 5, scope: !238)
!244 = !DILocation(line: 82, column: 1, scope: !238)
!245 = distinct !DISubprogram(name: "writer", scope: !108, file: !108, line: 134, type: !246, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!246 = !DISubroutineType(types: !247)
!247 = !{!5, !5}
!248 = !DILocalVariable(name: "arg", arg: 1, scope: !245, file: !108, line: 134, type: !5)
!249 = !DILocation(line: 134, column: 14, scope: !245)
!250 = !DILocalVariable(name: "tid", scope: !245, file: !108, line: 136, type: !6)
!251 = !DILocation(line: 136, column: 15, scope: !245)
!252 = !DILocation(line: 136, column: 44, scope: !245)
!253 = !DILocation(line: 136, column: 32, scope: !245)
!254 = !DILocation(line: 136, column: 21, scope: !245)
!255 = !DILocation(line: 137, column: 20, scope: !245)
!256 = !DILocation(line: 137, column: 5, scope: !245)
!257 = !DILocation(line: 138, column: 15, scope: !245)
!258 = !DILocation(line: 138, column: 5, scope: !245)
!259 = !DILocation(line: 139, column: 20, scope: !245)
!260 = !DILocation(line: 139, column: 5, scope: !245)
!261 = !DILocation(line: 140, column: 5, scope: !245)
!262 = distinct !DISubprogram(name: "reader", scope: !108, file: !108, line: 144, type: !246, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!263 = !DILocalVariable(name: "arg", arg: 1, scope: !262, file: !108, line: 144, type: !5)
!264 = !DILocation(line: 144, column: 14, scope: !262)
!265 = !DILocalVariable(name: "tid", scope: !262, file: !108, line: 146, type: !6)
!266 = !DILocation(line: 146, column: 15, scope: !262)
!267 = !DILocation(line: 146, column: 44, scope: !262)
!268 = !DILocation(line: 146, column: 32, scope: !262)
!269 = !DILocation(line: 146, column: 21, scope: !262)
!270 = !DILocation(line: 147, column: 20, scope: !262)
!271 = !DILocation(line: 147, column: 5, scope: !262)
!272 = !DILocation(line: 148, column: 15, scope: !262)
!273 = !DILocation(line: 148, column: 5, scope: !262)
!274 = !DILocation(line: 149, column: 20, scope: !262)
!275 = !DILocation(line: 149, column: 5, scope: !262)
!276 = !DILocation(line: 151, column: 5, scope: !262)
!277 = distinct !DISubprogram(name: "fini", scope: !20, file: !20, line: 56, type: !109, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!278 = !DILocalVariable(name: "x", scope: !277, file: !20, line: 58, type: !6)
!279 = !DILocation(line: 58, column: 15, scope: !277)
!280 = !DILocation(line: 58, column: 19, scope: !277)
!281 = !DILocalVariable(name: "y", scope: !277, file: !20, line: 59, type: !6)
!282 = !DILocation(line: 59, column: 15, scope: !277)
!283 = !DILocation(line: 59, column: 19, scope: !277)
!284 = !DILocation(line: 60, column: 5, scope: !285)
!285 = distinct !DILexicalBlock(scope: !286, file: !20, line: 60, column: 5)
!286 = distinct !DILexicalBlock(scope: !277, file: !20, line: 60, column: 5)
!287 = !DILocation(line: 60, column: 5, scope: !286)
!288 = !DILocation(line: 61, column: 5, scope: !289)
!289 = distinct !DILexicalBlock(scope: !290, file: !20, line: 61, column: 5)
!290 = distinct !DILexicalBlock(scope: !277, file: !20, line: 61, column: 5)
!291 = !DILocation(line: 61, column: 5, scope: !290)
!292 = !DILocation(line: 62, column: 5, scope: !277)
!293 = !DILocation(line: 62, column: 5, scope: !294)
!294 = distinct !DILexicalBlock(scope: !277, file: !20, line: 62, column: 5)
!295 = !DILocation(line: 62, column: 5, scope: !296)
!296 = distinct !DILexicalBlock(scope: !294, file: !20, line: 62, column: 5)
!297 = !DILocation(line: 62, column: 5, scope: !298)
!298 = distinct !DILexicalBlock(scope: !296, file: !20, line: 62, column: 5)
!299 = !DILocation(line: 62, column: 5, scope: !300)
!300 = distinct !DILexicalBlock(scope: !298, file: !20, line: 62, column: 5)
!301 = !DILocation(line: 63, column: 1, scope: !277)
!302 = distinct !DISubprogram(name: "writer_cs", scope: !20, file: !20, line: 27, type: !117, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!303 = !DILocalVariable(name: "tid", arg: 1, scope: !302, file: !20, line: 27, type: !6)
!304 = !DILocation(line: 27, column: 21, scope: !302)
!305 = !DILocation(line: 29, column: 5, scope: !302)
!306 = !DILocation(line: 30, column: 11, scope: !302)
!307 = !DILocation(line: 31, column: 11, scope: !302)
!308 = !DILocation(line: 32, column: 5, scope: !302)
!309 = !DILocation(line: 33, column: 5, scope: !302)
!310 = !DILocation(line: 33, column: 5, scope: !311)
!311 = distinct !DILexicalBlock(scope: !302, file: !20, line: 33, column: 5)
!312 = !DILocation(line: 33, column: 5, scope: !313)
!313 = distinct !DILexicalBlock(scope: !311, file: !20, line: 33, column: 5)
!314 = !DILocation(line: 33, column: 5, scope: !315)
!315 = distinct !DILexicalBlock(scope: !313, file: !20, line: 33, column: 5)
!316 = !DILocation(line: 34, column: 1, scope: !302)
!317 = distinct !DISubprogram(name: "seqlock_acquire", scope: !56, file: !56, line: 81, type: !318, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!318 = !DISubroutineType(types: !319)
!319 = !{null, !320}
!320 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !90, size: 64)
!321 = !DILocalVariable(name: "seq", arg: 1, scope: !317, file: !56, line: 81, type: !320)
!322 = !DILocation(line: 81, column: 28, scope: !317)
!323 = !DILocalVariable(name: "count", scope: !317, file: !56, line: 83, type: !324)
!324 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqvalue_t", file: !56, line: 28, baseType: !6)
!325 = !DILocation(line: 83, column: 16, scope: !317)
!326 = !DILocalVariable(name: "o_count", scope: !317, file: !56, line: 84, type: !324)
!327 = !DILocation(line: 84, column: 16, scope: !317)
!328 = !DILocation(line: 86, column: 5, scope: !317)
!329 = !DILocation(line: 88, column: 37, scope: !330)
!330 = distinct !DILexicalBlock(scope: !317, file: !56, line: 86, column: 8)
!331 = !DILocation(line: 88, column: 17, scope: !330)
!332 = !DILocation(line: 88, column: 15, scope: !330)
!333 = !DILocation(line: 91, column: 42, scope: !330)
!334 = !DILocation(line: 91, column: 47, scope: !330)
!335 = !DILocation(line: 91, column: 57, scope: !330)
!336 = !DILocation(line: 91, column: 64, scope: !330)
!337 = !DILocation(line: 91, column: 70, scope: !330)
!338 = !DILocation(line: 91, column: 19, scope: !330)
!339 = !DILocation(line: 91, column: 17, scope: !330)
!340 = !DILocation(line: 94, column: 13, scope: !341)
!341 = distinct !DILexicalBlock(scope: !330, file: !56, line: 94, column: 13)
!342 = !DILocation(line: 94, column: 24, scope: !341)
!343 = !DILocation(line: 94, column: 21, scope: !341)
!344 = !DILocation(line: 94, column: 13, scope: !330)
!345 = !DILocation(line: 95, column: 13, scope: !346)
!346 = distinct !DILexicalBlock(scope: !341, file: !56, line: 94, column: 31)
!347 = !DILocation(line: 97, column: 5, scope: !330)
!348 = distinct !{!348, !328, !349}
!349 = !DILocation(line: 97, column: 18, scope: !317)
!350 = !DILocation(line: 99, column: 5, scope: !317)
!351 = !DILocation(line: 100, column: 1, scope: !317)
!352 = distinct !DISubprogram(name: "seqlock_release", scope: !56, file: !56, line: 113, type: !318, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!353 = !DILocalVariable(name: "seq", arg: 1, scope: !352, file: !56, line: 113, type: !320)
!354 = !DILocation(line: 113, column: 28, scope: !352)
!355 = !DILocalVariable(name: "cur_val", scope: !352, file: !56, line: 117, type: !324)
!356 = !DILocation(line: 117, column: 16, scope: !352)
!357 = !DILocation(line: 117, column: 46, scope: !352)
!358 = !DILocation(line: 117, column: 51, scope: !352)
!359 = !DILocation(line: 117, column: 26, scope: !352)
!360 = !DILocation(line: 118, column: 5, scope: !361)
!361 = distinct !DILexicalBlock(scope: !362, file: !56, line: 118, column: 5)
!362 = distinct !DILexicalBlock(scope: !352, file: !56, line: 118, column: 5)
!363 = !DILocation(line: 118, column: 5, scope: !362)
!364 = !DILocation(line: 119, column: 26, scope: !352)
!365 = !DILocation(line: 119, column: 31, scope: !352)
!366 = !DILocation(line: 119, column: 41, scope: !352)
!367 = !DILocation(line: 119, column: 49, scope: !352)
!368 = !DILocation(line: 119, column: 5, scope: !352)
!369 = !DILocation(line: 122, column: 1, scope: !352)
!370 = distinct !DISubprogram(name: "reader_cs", scope: !20, file: !20, line: 37, type: !117, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!371 = !DILocalVariable(name: "tid", arg: 1, scope: !370, file: !20, line: 37, type: !6)
!372 = !DILocation(line: 37, column: 21, scope: !370)
!373 = !DILocalVariable(name: "a", scope: !370, file: !20, line: 39, type: !6)
!374 = !DILocation(line: 39, column: 15, scope: !370)
!375 = !DILocalVariable(name: "b", scope: !370, file: !20, line: 40, type: !6)
!376 = !DILocation(line: 40, column: 15, scope: !370)
!377 = !DILocalVariable(name: "s", scope: !370, file: !20, line: 41, type: !324)
!378 = !DILocation(line: 41, column: 16, scope: !370)
!379 = !DILocation(line: 43, column: 5, scope: !370)
!380 = !DILocalVariable(name: "__tmp", scope: !381, file: !20, line: 43, type: !382)
!381 = distinct !DILexicalBlock(scope: !370, file: !20, line: 43, column: 5)
!382 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 44, baseType: !383)
!383 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!384 = !DILocation(line: 43, column: 5, scope: !381)
!385 = !DILocation(line: 43, column: 5, scope: !386)
!386 = distinct !DILexicalBlock(scope: !387, file: !20, line: 43, column: 5)
!387 = distinct !DILexicalBlock(scope: !381, file: !20, line: 43, column: 5)
!388 = !DILocation(line: 44, column: 13, scope: !389)
!389 = distinct !DILexicalBlock(scope: !387, file: !20, line: 43, column: 14)
!390 = !DILocation(line: 44, column: 11, scope: !389)
!391 = !DILocation(line: 45, column: 13, scope: !389)
!392 = !DILocation(line: 45, column: 11, scope: !389)
!393 = !DILocation(line: 46, column: 13, scope: !389)
!394 = !DILocation(line: 46, column: 11, scope: !389)
!395 = !DILocation(line: 48, column: 5, scope: !387)
!396 = !DILocation(line: 48, column: 5, scope: !381)
!397 = distinct !{!397, !384, !396, !195}
!398 = !DILocation(line: 50, column: 5, scope: !399)
!399 = distinct !DILexicalBlock(scope: !400, file: !20, line: 50, column: 5)
!400 = distinct !DILexicalBlock(scope: !370, file: !20, line: 50, column: 5)
!401 = !DILocation(line: 50, column: 5, scope: !400)
!402 = !DILocation(line: 51, column: 5, scope: !403)
!403 = distinct !DILexicalBlock(scope: !404, file: !20, line: 51, column: 5)
!404 = distinct !DILexicalBlock(scope: !370, file: !20, line: 51, column: 5)
!405 = !DILocation(line: 51, column: 5, scope: !404)
!406 = !DILocation(line: 52, column: 5, scope: !370)
!407 = !DILocation(line: 52, column: 5, scope: !408)
!408 = distinct !DILexicalBlock(scope: !370, file: !20, line: 52, column: 5)
!409 = !DILocation(line: 52, column: 5, scope: !410)
!410 = distinct !DILexicalBlock(scope: !408, file: !20, line: 52, column: 5)
!411 = !DILocation(line: 52, column: 5, scope: !412)
!412 = distinct !DILexicalBlock(scope: !410, file: !20, line: 52, column: 5)
!413 = !DILocation(line: 52, column: 5, scope: !414)
!414 = distinct !DILexicalBlock(scope: !412, file: !20, line: 52, column: 5)
!415 = !DILocation(line: 52, column: 5, scope: !416)
!416 = distinct !DILexicalBlock(scope: !414, file: !20, line: 52, column: 5)
!417 = !DILocation(line: 53, column: 1, scope: !370)
!418 = distinct !DISubprogram(name: "verification_loop_begin", scope: !239, file: !239, line: 28, type: !109, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!419 = !DILocation(line: 31, column: 1, scope: !418)
!420 = distinct !DISubprogram(name: "verification_spin_start", scope: !239, file: !239, line: 33, type: !109, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!421 = !DILocation(line: 36, column: 1, scope: !420)
!422 = distinct !DISubprogram(name: "seqlock_rbegin", scope: !56, file: !56, line: 137, type: !423, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!423 = !DISubroutineType(types: !424)
!424 = !{!324, !320}
!425 = !DILocalVariable(name: "seq", arg: 1, scope: !422, file: !56, line: 137, type: !320)
!426 = !DILocation(line: 137, column: 27, scope: !422)
!427 = !DILocation(line: 139, column: 32, scope: !422)
!428 = !DILocation(line: 139, column: 12, scope: !422)
!429 = !DILocation(line: 139, column: 5, scope: !422)
!430 = distinct !DISubprogram(name: "seqlock_rend", scope: !56, file: !56, line: 154, type: !431, scopeLine: 155, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!431 = !DISubroutineType(types: !432)
!432 = !{!382, !320, !324}
!433 = !DILocalVariable(name: "seq", arg: 1, scope: !430, file: !56, line: 154, type: !320)
!434 = !DILocation(line: 154, column: 25, scope: !430)
!435 = !DILocalVariable(name: "sv", arg: 2, scope: !430, file: !56, line: 154, type: !324)
!436 = !DILocation(line: 154, column: 41, scope: !430)
!437 = !DILocation(line: 156, column: 5, scope: !438)
!438 = distinct !DILexicalBlock(scope: !439, file: !56, line: 156, column: 5)
!439 = distinct !DILexicalBlock(scope: !430, file: !56, line: 156, column: 5)
!440 = !DILocation(line: 156, column: 5, scope: !439)
!441 = !DILocation(line: 157, column: 5, scope: !430)
!442 = !DILocation(line: 160, column: 32, scope: !430)
!443 = !DILocation(line: 160, column: 37, scope: !430)
!444 = !DILocation(line: 160, column: 12, scope: !430)
!445 = !DILocation(line: 160, column: 50, scope: !430)
!446 = !DILocation(line: 160, column: 47, scope: !430)
!447 = !DILocation(line: 160, column: 5, scope: !430)
!448 = distinct !DISubprogram(name: "verification_spin_end", scope: !239, file: !239, line: 38, type: !449, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!449 = !DISubroutineType(types: !450)
!450 = !{null, !166}
!451 = !DILocalVariable(name: "v", arg: 1, scope: !448, file: !239, line: 38, type: !166)
!452 = !DILocation(line: 38, column: 27, scope: !448)
!453 = !DILocation(line: 41, column: 1, scope: !448)
!454 = distinct !DISubprogram(name: "_seqlock_await_even", scope: !56, file: !56, line: 48, type: !423, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!455 = !DILocalVariable(name: "seq", arg: 1, scope: !454, file: !56, line: 48, type: !320)
!456 = !DILocation(line: 48, column: 32, scope: !454)
!457 = !DILocalVariable(name: "count", scope: !454, file: !56, line: 50, type: !324)
!458 = !DILocation(line: 50, column: 16, scope: !454)
!459 = !DILocation(line: 50, column: 44, scope: !454)
!460 = !DILocation(line: 50, column: 49, scope: !454)
!461 = !DILocation(line: 50, column: 24, scope: !454)
!462 = !DILocation(line: 51, column: 5, scope: !454)
!463 = !DILocation(line: 51, column: 12, scope: !454)
!464 = !DILocation(line: 52, column: 42, scope: !465)
!465 = distinct !DILexicalBlock(scope: !454, file: !56, line: 51, column: 28)
!466 = !DILocation(line: 52, column: 47, scope: !465)
!467 = !DILocation(line: 52, column: 57, scope: !465)
!468 = !DILocation(line: 52, column: 17, scope: !465)
!469 = !DILocation(line: 52, column: 15, scope: !465)
!470 = distinct !{!470, !462, !471, !195}
!471 = !DILocation(line: 53, column: 5, scope: !454)
!472 = !DILocation(line: 54, column: 5, scope: !473)
!473 = distinct !DILexicalBlock(scope: !474, file: !56, line: 54, column: 5)
!474 = distinct !DILexicalBlock(scope: !454, file: !56, line: 54, column: 5)
!475 = !DILocation(line: 54, column: 5, scope: !474)
!476 = !DILocation(line: 55, column: 12, scope: !454)
!477 = !DILocation(line: 55, column: 5, scope: !454)
!478 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !479, file: !479, line: 1110, type: !480, scopeLine: 1111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!479 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!480 = !DISubroutineType(types: !481)
!481 = !{!6, !482, !6, !6}
!482 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 64)
!483 = !DILocalVariable(name: "a", arg: 1, scope: !478, file: !479, line: 1110, type: !482)
!484 = !DILocation(line: 1110, column: 36, scope: !478)
!485 = !DILocalVariable(name: "e", arg: 2, scope: !478, file: !479, line: 1110, type: !6)
!486 = !DILocation(line: 1110, column: 49, scope: !478)
!487 = !DILocalVariable(name: "v", arg: 3, scope: !478, file: !479, line: 1110, type: !6)
!488 = !DILocation(line: 1110, column: 62, scope: !478)
!489 = !DILocalVariable(name: "exp", scope: !478, file: !479, line: 1112, type: !6)
!490 = !DILocation(line: 1112, column: 15, scope: !478)
!491 = !DILocation(line: 1112, column: 32, scope: !478)
!492 = !DILocation(line: 1113, column: 5, scope: !478)
!493 = !{i64 2147949033}
!494 = !DILocation(line: 1114, column: 34, scope: !478)
!495 = !DILocation(line: 1114, column: 37, scope: !478)
!496 = !DILocation(line: 1114, column: 58, scope: !478)
!497 = !DILocation(line: 1114, column: 5, scope: !478)
!498 = !DILocation(line: 1117, column: 5, scope: !478)
!499 = !{i64 2147949087}
!500 = !DILocation(line: 1118, column: 12, scope: !478)
!501 = !DILocation(line: 1118, column: 5, scope: !478)
!502 = distinct !DISubprogram(name: "vatomic_fence_rel", scope: !479, file: !479, line: 49, type: !109, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!503 = !DILocation(line: 51, column: 5, scope: !502)
!504 = !{i64 2147943073}
!505 = !DILocation(line: 53, column: 5, scope: !502)
!506 = !DILocation(line: 55, column: 5, scope: !502)
!507 = !{i64 2147943119}
!508 = !DILocation(line: 56, column: 1, scope: !502)
!509 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !479, file: !479, line: 186, type: !510, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!510 = !DISubroutineType(types: !511)
!511 = !{!6, !482}
!512 = !DILocalVariable(name: "a", arg: 1, scope: !509, file: !479, line: 186, type: !482)
!513 = !DILocation(line: 186, column: 33, scope: !509)
!514 = !DILocation(line: 188, column: 5, scope: !509)
!515 = !{i64 2147943753}
!516 = !DILocalVariable(name: "tmp", scope: !509, file: !479, line: 189, type: !6)
!517 = !DILocation(line: 189, column: 15, scope: !509)
!518 = !DILocation(line: 190, column: 10, scope: !509)
!519 = !DILocation(line: 190, column: 13, scope: !509)
!520 = !DILocation(line: 189, column: 32, scope: !509)
!521 = !DILocation(line: 191, column: 5, scope: !509)
!522 = !{i64 2147943799}
!523 = !DILocation(line: 192, column: 12, scope: !509)
!524 = !DILocation(line: 192, column: 5, scope: !509)
!525 = distinct !DISubprogram(name: "vatomic32_await_neq_acq", scope: !526, file: !526, line: 4253, type: !527, scopeLine: 4254, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!526 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!527 = !DISubroutineType(types: !528)
!528 = !{!6, !482, !6}
!529 = !DILocalVariable(name: "a", arg: 1, scope: !525, file: !526, line: 4253, type: !482)
!530 = !DILocation(line: 4253, column: 38, scope: !525)
!531 = !DILocalVariable(name: "c", arg: 2, scope: !525, file: !526, line: 4253, type: !6)
!532 = !DILocation(line: 4253, column: 51, scope: !525)
!533 = !DILocalVariable(name: "cur", scope: !525, file: !526, line: 4255, type: !6)
!534 = !DILocation(line: 4255, column: 15, scope: !525)
!535 = !DILocation(line: 4256, column: 5, scope: !536)
!536 = distinct !DILexicalBlock(scope: !525, file: !526, line: 4256, column: 5)
!537 = !DILocation(line: 4256, column: 5, scope: !538)
!538 = distinct !DILexicalBlock(scope: !536, file: !526, line: 4256, column: 5)
!539 = !DILocation(line: 4257, column: 9, scope: !540)
!540 = distinct !DILexicalBlock(scope: !538, file: !526, line: 4256, column: 59)
!541 = !DILocation(line: 4257, column: 9, scope: !542)
!542 = distinct !DILexicalBlock(scope: !540, file: !526, line: 4257, column: 9)
!543 = !DILocation(line: 4258, column: 5, scope: !540)
!544 = distinct !{!544, !535, !545, !195}
!545 = !DILocation(line: 4258, column: 5, scope: !536)
!546 = !DILocation(line: 4259, column: 12, scope: !525)
!547 = !DILocation(line: 4259, column: 5, scope: !525)
!548 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !479, file: !479, line: 201, type: !510, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!549 = !DILocalVariable(name: "a", arg: 1, scope: !548, file: !479, line: 201, type: !482)
!550 = !DILocation(line: 201, column: 33, scope: !548)
!551 = !DILocation(line: 203, column: 5, scope: !548)
!552 = !{i64 2147943837}
!553 = !DILocalVariable(name: "tmp", scope: !548, file: !479, line: 204, type: !6)
!554 = !DILocation(line: 204, column: 15, scope: !548)
!555 = !DILocation(line: 205, column: 10, scope: !548)
!556 = !DILocation(line: 205, column: 13, scope: !548)
!557 = !DILocation(line: 204, column: 32, scope: !548)
!558 = !DILocation(line: 206, column: 5, scope: !548)
!559 = !{i64 2147943883}
!560 = !DILocation(line: 207, column: 12, scope: !548)
!561 = !DILocation(line: 207, column: 5, scope: !548)
!562 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !479, file: !479, line: 446, type: !563, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!563 = !DISubroutineType(types: !564)
!564 = !{null, !482, !6}
!565 = !DILocalVariable(name: "a", arg: 1, scope: !562, file: !479, line: 446, type: !482)
!566 = !DILocation(line: 446, column: 34, scope: !562)
!567 = !DILocalVariable(name: "v", arg: 2, scope: !562, file: !479, line: 446, type: !6)
!568 = !DILocation(line: 446, column: 47, scope: !562)
!569 = !DILocation(line: 448, column: 5, scope: !562)
!570 = !{i64 2147945265}
!571 = !DILocation(line: 449, column: 23, scope: !562)
!572 = !DILocation(line: 449, column: 26, scope: !562)
!573 = !DILocation(line: 449, column: 30, scope: !562)
!574 = !DILocation(line: 449, column: 5, scope: !562)
!575 = !DILocation(line: 450, column: 5, scope: !562)
!576 = !{i64 2147945311}
!577 = !DILocation(line: 451, column: 1, scope: !562)
!578 = distinct !DISubprogram(name: "vatomic_fence_acq", scope: !479, file: !479, line: 34, type: !109, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!579 = !DILocation(line: 36, column: 5, scope: !578)
!580 = !{i64 2147942989}
!581 = !DILocation(line: 38, column: 5, scope: !578)
!582 = !DILocation(line: 40, column: 5, scope: !578)
!583 = !{i64 2147943035}
!584 = !DILocation(line: 41, column: 1, scope: !578)
