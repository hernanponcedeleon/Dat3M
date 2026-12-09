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
    #dbg_declare(ptr %3, !175, !DIExpression(), !177)
  store i64 0, ptr %3, align 8, !dbg !177
  br label %6, !dbg !178

6:                                                ; preds = %15, %0
  %7 = load i64, ptr %3, align 8, !dbg !179
  %8 = icmp ult i64 %7, 2, !dbg !181
  br i1 %8, label %9, label %18, !dbg !182

9:                                                ; preds = %6
  %10 = load i64, ptr %3, align 8, !dbg !183
  %11 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %10, !dbg !185
  %12 = load i64, ptr %3, align 8, !dbg !186
  %13 = inttoptr i64 %12 to ptr, !dbg !187
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #4, !dbg !188
  br label %15, !dbg !189

15:                                               ; preds = %9
  %16 = load i64, ptr %3, align 8, !dbg !190
  %17 = add i64 %16, 1, !dbg !190
  store i64 %17, ptr %3, align 8, !dbg !190
  br label %6, !dbg !191, !llvm.loop !192

18:                                               ; preds = %6
    #dbg_declare(ptr %4, !195, !DIExpression(), !197)
  store i64 2, ptr %4, align 8, !dbg !197
  br label %19, !dbg !198

19:                                               ; preds = %28, %18
  %20 = load i64, ptr %4, align 8, !dbg !199
  %21 = icmp ult i64 %20, 4, !dbg !201
  br i1 %21, label %22, label %31, !dbg !202

22:                                               ; preds = %19
  %23 = load i64, ptr %4, align 8, !dbg !203
  %24 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %23, !dbg !205
  %25 = load i64, ptr %4, align 8, !dbg !206
  %26 = inttoptr i64 %25 to ptr, !dbg !207
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #4, !dbg !208
  br label %28, !dbg !209

28:                                               ; preds = %22
  %29 = load i64, ptr %4, align 8, !dbg !210
  %30 = add i64 %29, 1, !dbg !210
  store i64 %30, ptr %4, align 8, !dbg !210
  br label %19, !dbg !211, !llvm.loop !212

31:                                               ; preds = %19
  call void @post(), !dbg !214
    #dbg_declare(ptr %5, !215, !DIExpression(), !217)
  store i64 0, ptr %5, align 8, !dbg !217
  br label %32, !dbg !218

32:                                               ; preds = %40, %31
  %33 = load i64, ptr %5, align 8, !dbg !219
  %34 = icmp ult i64 %33, 4, !dbg !221
  br i1 %34, label %35, label %43, !dbg !222

35:                                               ; preds = %32
  %36 = load i64, ptr %5, align 8, !dbg !223
  %37 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %36, !dbg !225
  %38 = load i64, ptr %37, align 8, !dbg !225
  %39 = call i32 @pthread_join(i64 noundef %38, ptr noundef null), !dbg !226
  br label %40, !dbg !227

40:                                               ; preds = %35
  %41 = load i64, ptr %5, align 8, !dbg !228
  %42 = add i64 %41, 1, !dbg !228
  store i64 %42, ptr %5, align 8, !dbg !228
  br label %32, !dbg !229, !llvm.loop !230

43:                                               ; preds = %32
  call void @check(), !dbg !232
  call void @fini(), !dbg !233
  ret i32 0, !dbg !234
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @writer(ptr noundef %0) #0 !dbg !235 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !238, !DIExpression(), !239)
    #dbg_declare(ptr %3, !240, !DIExpression(), !241)
  %4 = load ptr, ptr %2, align 8, !dbg !242
  %5 = ptrtoint ptr %4 to i64, !dbg !243
  %6 = trunc i64 %5 to i32, !dbg !244
  store i32 %6, ptr %3, align 4, !dbg !241
  %7 = load i32, ptr %3, align 4, !dbg !245
  call void @writer_acquire(i32 noundef %7), !dbg !246
  %8 = load i32, ptr %3, align 4, !dbg !247
  call void @writer_cs(i32 noundef %8), !dbg !248
  %9 = load i32, ptr %3, align 4, !dbg !249
  call void @writer_release(i32 noundef %9), !dbg !250
  ret ptr null, !dbg !251
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @reader(ptr noundef %0) #0 !dbg !252 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !253, !DIExpression(), !254)
    #dbg_declare(ptr %3, !255, !DIExpression(), !256)
  %4 = load ptr, ptr %2, align 8, !dbg !257
  %5 = ptrtoint ptr %4 to i64, !dbg !258
  %6 = trunc i64 %5 to i32, !dbg !259
  store i32 %6, ptr %3, align 4, !dbg !256
  %7 = load i32, ptr %3, align 4, !dbg !260
  call void @reader_acquire(i32 noundef %7), !dbg !261
  %8 = load i32, ptr %3, align 4, !dbg !262
  call void @reader_cs(i32 noundef %8), !dbg !263
  %9 = load i32, ptr %3, align 4, !dbg !264
  call void @reader_release(i32 noundef %9), !dbg !265
  ret ptr null, !dbg !266
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !267 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
    #dbg_declare(ptr %1, !268, !DIExpression(), !269)
  %3 = load i32, ptr @g_cs_x, align 4, !dbg !270
  store i32 %3, ptr %1, align 4, !dbg !269
    #dbg_declare(ptr %2, !271, !DIExpression(), !272)
  %4 = load i32, ptr @g_cs_y, align 4, !dbg !273
  store i32 %4, ptr %2, align 4, !dbg !272
  %5 = load i32, ptr %1, align 4, !dbg !274
  %6 = load i32, ptr %2, align 4, !dbg !274
  %7 = icmp eq i32 %5, %6, !dbg !274
  br i1 %7, label %8, label %9, !dbg !277

8:                                                ; preds = %0
  br label %10, !dbg !277

9:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 55, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !274
  unreachable, !dbg !274

10:                                               ; preds = %8
  %11 = load i32, ptr %1, align 4, !dbg !278
  %12 = icmp eq i32 %11, 2, !dbg !278
  br i1 %12, label %13, label %14, !dbg !281

13:                                               ; preds = %10
  br label %15, !dbg !281

14:                                               ; preds = %10
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 56, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !278
  unreachable, !dbg !278

15:                                               ; preds = %13
  br label %16, !dbg !282

16:                                               ; preds = %15
  br label %17, !dbg !283

17:                                               ; preds = %16
  %18 = load i32, ptr %1, align 4, !dbg !285
  br label %19, !dbg !285

19:                                               ; preds = %17
  %20 = load i32, ptr %2, align 4, !dbg !287
  br label %21, !dbg !287

21:                                               ; preds = %19
  br label %22, !dbg !289

22:                                               ; preds = %21
  br label %23, !dbg !287

23:                                               ; preds = %22
  br label %24, !dbg !285

24:                                               ; preds = %23
  br label %25, !dbg !283

25:                                               ; preds = %24
  ret void, !dbg !291
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !292 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !293, !DIExpression(), !294)
  call void @seqlock_acquire(ptr noundef @lock), !dbg !295
  %3 = load i32, ptr @g_cs_x, align 4, !dbg !296
  %4 = add i32 %3, 1, !dbg !296
  store i32 %4, ptr @g_cs_x, align 4, !dbg !296
  %5 = load i32, ptr @g_cs_y, align 4, !dbg !297
  %6 = add i32 %5, 1, !dbg !297
  store i32 %6, ptr @g_cs_y, align 4, !dbg !297
  call void @seqlock_release(ptr noundef @lock), !dbg !298
  br label %7, !dbg !299

7:                                                ; preds = %1
  br label %8, !dbg !300

8:                                                ; preds = %7
  %9 = load i32, ptr %2, align 4, !dbg !302
  br label %10, !dbg !302

10:                                               ; preds = %8
  br label %11, !dbg !304

11:                                               ; preds = %10
  br label %12, !dbg !302

12:                                               ; preds = %11
  br label %13, !dbg !300

13:                                               ; preds = %12
  ret void, !dbg !306
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @seqlock_acquire(ptr noundef %0) #0 !dbg !307 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !311, !DIExpression(), !312)
    #dbg_declare(ptr %3, !313, !DIExpression(), !315)
  store i32 0, ptr %3, align 4, !dbg !315
    #dbg_declare(ptr %4, !316, !DIExpression(), !317)
  store i32 0, ptr %4, align 4, !dbg !317
  br label %5, !dbg !318

5:                                                ; preds = %19, %1
  %6 = load ptr, ptr %2, align 8, !dbg !319
  %7 = call i32 @_seqlock_await_even(ptr noundef %6), !dbg !321
  store i32 %7, ptr %3, align 4, !dbg !322
  %8 = load ptr, ptr %2, align 8, !dbg !323
  %9 = getelementptr inbounds %struct.seqlock_s, ptr %8, i32 0, i32 0, !dbg !324
  %10 = load i32, ptr %3, align 4, !dbg !325
  %11 = load i32, ptr %3, align 4, !dbg !326
  %12 = add i32 %11, 1, !dbg !327
  %13 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %9, i32 noundef %10, i32 noundef %12), !dbg !328
  store i32 %13, ptr %4, align 4, !dbg !329
  %14 = load i32, ptr %4, align 4, !dbg !330
  %15 = load i32, ptr %3, align 4, !dbg !332
  %16 = icmp eq i32 %14, %15, !dbg !333
  br i1 %16, label %17, label %18, !dbg !334

17:                                               ; preds = %5
  br label %20, !dbg !335

18:                                               ; preds = %5
  br label %19, !dbg !337

19:                                               ; preds = %18
  br i1 true, label %5, label %20, !dbg !337, !llvm.loop !338

20:                                               ; preds = %19, %17
  call void @vatomic_fence_rel(), !dbg !340
  ret void, !dbg !341
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @seqlock_release(ptr noundef %0) #0 !dbg !342 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !343, !DIExpression(), !344)
    #dbg_declare(ptr %3, !345, !DIExpression(), !346)
  %4 = load ptr, ptr %2, align 8, !dbg !347
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !348
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !349
  store i32 %6, ptr %3, align 4, !dbg !346
  %7 = load i32, ptr %3, align 4, !dbg !350
  %8 = zext i32 %7 to i64, !dbg !350
  %9 = and i64 %8, 1, !dbg !350
  %10 = icmp eq i64 %9, 1, !dbg !350
  br i1 %10, label %11, label %12, !dbg !353

11:                                               ; preds = %1
  br label %13, !dbg !353

12:                                               ; preds = %1
  call void @__assert_fail(ptr noundef @.str.7, ptr noundef @.str.6, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.seqlock_release) #5, !dbg !350
  unreachable, !dbg !350

13:                                               ; preds = %11
  %14 = load ptr, ptr %2, align 8, !dbg !354
  %15 = getelementptr inbounds %struct.seqlock_s, ptr %14, i32 0, i32 0, !dbg !355
  %16 = load i32, ptr %3, align 4, !dbg !356
  %17 = add i32 %16, 1, !dbg !357
  call void @vatomic32_write_rel(ptr noundef %15, i32 noundef %17), !dbg !358
  ret void, !dbg !359
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !360 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !361, !DIExpression(), !362)
    #dbg_declare(ptr %3, !363, !DIExpression(), !364)
  store i32 0, ptr %3, align 4, !dbg !364
    #dbg_declare(ptr %4, !365, !DIExpression(), !366)
  store i32 0, ptr %4, align 4, !dbg !366
    #dbg_declare(ptr %5, !367, !DIExpression(), !368)
  store i32 0, ptr %5, align 4, !dbg !368
  br label %6, !dbg !369

6:                                                ; preds = %10, %1
  %7 = call i32 @seqlock_rbegin(ptr noundef @lock), !dbg !370
  store i32 %7, ptr %5, align 4, !dbg !372
  %8 = load i32, ptr @g_cs_x, align 4, !dbg !373
  store i32 %8, ptr %3, align 4, !dbg !374
  %9 = load i32, ptr @g_cs_y, align 4, !dbg !375
  store i32 %9, ptr %4, align 4, !dbg !376
  br label %10, !dbg !377

10:                                               ; preds = %6
  %11 = load i32, ptr %5, align 4, !dbg !378
  %12 = call i1 @seqlock_rend(ptr noundef @lock, i32 noundef %11), !dbg !378
  %13 = xor i1 %12, true, !dbg !378
  br i1 %13, label %6, label %14, !dbg !377, !llvm.loop !379

14:                                               ; preds = %10
  %15 = load i32, ptr %3, align 4, !dbg !380
  %16 = load i32, ptr %4, align 4, !dbg !380
  %17 = icmp eq i32 %15, %16, !dbg !380
  br i1 %17, label %18, label %19, !dbg !383

18:                                               ; preds = %14
  br label %20, !dbg !383

19:                                               ; preds = %14
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 45, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !380
  unreachable, !dbg !380

20:                                               ; preds = %18
  %21 = load i32, ptr %5, align 4, !dbg !384
  %22 = and i32 %21, 1, !dbg !384
  %23 = icmp eq i32 %22, 0, !dbg !384
  br i1 %23, label %24, label %25, !dbg !387

24:                                               ; preds = %20
  br label %26, !dbg !387

25:                                               ; preds = %20
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 46, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !384
  unreachable, !dbg !384

26:                                               ; preds = %24
  br label %27, !dbg !388

27:                                               ; preds = %26
  br label %28, !dbg !389

28:                                               ; preds = %27
  %29 = load i32, ptr %2, align 4, !dbg !391
  br label %30, !dbg !391

30:                                               ; preds = %28
  %31 = load i32, ptr %3, align 4, !dbg !393
  br label %32, !dbg !393

32:                                               ; preds = %30
  %33 = load i32, ptr %4, align 4, !dbg !395
  br label %34, !dbg !395

34:                                               ; preds = %32
  br label %35, !dbg !397

35:                                               ; preds = %34
  br label %36, !dbg !395

36:                                               ; preds = %35
  br label %37, !dbg !393

37:                                               ; preds = %36
  br label %38, !dbg !391

38:                                               ; preds = %37
  br label %39, !dbg !389

39:                                               ; preds = %38
  ret void, !dbg !399
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @seqlock_rbegin(ptr noundef %0) #0 !dbg !400 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !403, !DIExpression(), !404)
  %3 = load ptr, ptr %2, align 8, !dbg !405
  %4 = call i32 @_seqlock_await_even(ptr noundef %3), !dbg !406
  ret i32 %4, !dbg !407
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @seqlock_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !408 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !413, !DIExpression(), !414)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !415, !DIExpression(), !416)
  %5 = load i32, ptr %4, align 4, !dbg !417
  %6 = and i32 %5, 1, !dbg !417
  %7 = icmp eq i32 %6, 0, !dbg !417
  br i1 %7, label %8, label %9, !dbg !420

8:                                                ; preds = %2
  br label %10, !dbg !420

9:                                                ; preds = %2
  call void @__assert_fail(ptr noundef @.str.8, ptr noundef @.str.6, i32 noundef 156, ptr noundef @__PRETTY_FUNCTION__.seqlock_rend) #5, !dbg !417
  unreachable, !dbg !417

10:                                               ; preds = %8
  call void @vatomic_fence_acq(), !dbg !421
  %11 = load ptr, ptr %3, align 8, !dbg !422
  %12 = getelementptr inbounds %struct.seqlock_s, ptr %11, i32 0, i32 0, !dbg !423
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12), !dbg !424
  %14 = load i32, ptr %4, align 4, !dbg !425
  %15 = icmp eq i32 %13, %14, !dbg !426
  ret i1 %15, !dbg !427
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @_seqlock_await_even(ptr noundef %0) #0 !dbg !428 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !429, !DIExpression(), !430)
    #dbg_declare(ptr %3, !431, !DIExpression(), !432)
  %4 = load ptr, ptr %2, align 8, !dbg !433
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !434
  %6 = call i32 @vatomic32_read_acq(ptr noundef %5), !dbg !435
  store i32 %6, ptr %3, align 4, !dbg !432
  br label %7, !dbg !436

7:                                                ; preds = %11, %1
  %8 = load i32, ptr %3, align 4, !dbg !437
  %9 = and i32 %8, 1, !dbg !437
  %10 = icmp eq i32 %9, 1, !dbg !437
  br i1 %10, label %11, label %16, !dbg !436

11:                                               ; preds = %7
  %12 = load ptr, ptr %2, align 8, !dbg !438
  %13 = getelementptr inbounds %struct.seqlock_s, ptr %12, i32 0, i32 0, !dbg !440
  %14 = load i32, ptr %3, align 4, !dbg !441
  %15 = call i32 @vatomic32_await_neq_acq(ptr noundef %13, i32 noundef %14), !dbg !442
  store i32 %15, ptr %3, align 4, !dbg !443
  br label %7, !dbg !436, !llvm.loop !444

16:                                               ; preds = %7
  %17 = load i32, ptr %3, align 4, !dbg !446
  %18 = and i32 %17, 1, !dbg !446
  %19 = icmp eq i32 %18, 0, !dbg !446
  br i1 %19, label %20, label %21, !dbg !449

20:                                               ; preds = %16
  br label %22, !dbg !449

21:                                               ; preds = %16
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.6, i32 noundef 54, ptr noundef @__PRETTY_FUNCTION__._seqlock_await_even) #5, !dbg !446
  unreachable, !dbg !446

22:                                               ; preds = %20
  %23 = load i32, ptr %3, align 4, !dbg !450
  ret i32 %23, !dbg !451
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !452 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !457, !DIExpression(), !458)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !459, !DIExpression(), !460)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !461, !DIExpression(), !462)
    #dbg_declare(ptr %7, !463, !DIExpression(), !464)
    #dbg_declare(ptr %8, !465, !DIExpression(), !466)
  %9 = load i32, ptr %6, align 4, !dbg !467
  %10 = load i32, ptr %5, align 4, !dbg !468
  %11 = load ptr, ptr %4, align 8, !dbg !469
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !470
  %13 = call { i32, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldaxr ${0:w}, $4\0Acmp ${0:w}, ${3:w}\0Ab.ne 2f\0Astxr  ${1:w}, ${2:w}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #4, !dbg !471, !srcloc !472
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !471
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !471
  store i32 %14, ptr %7, align 4, !dbg !471
  store i32 %15, ptr %8, align 4, !dbg !471
  %16 = load i32, ptr %7, align 4, !dbg !473
  ret i32 %16, !dbg !474
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic_fence_rel() #0 !dbg !475 {
  call void asm sideeffect "dmb ish", "~{memory}"() #4, !dbg !477, !srcloc !478
  ret void, !dbg !479
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !480 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !485, !DIExpression(), !486)
    #dbg_declare(ptr %3, !487, !DIExpression(), !488)
  %4 = load ptr, ptr %2, align 8, !dbg !489
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !490
  %6 = call i32 asm sideeffect "ldar ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #4, !dbg !491, !srcloc !492
  store i32 %6, ptr %3, align 4, !dbg !491
  %7 = load i32, ptr %3, align 4, !dbg !493
  ret i32 %7, !dbg !494
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_neq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !495 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !498, !DIExpression(), !499)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !500, !DIExpression(), !501)
    #dbg_declare(ptr %5, !502, !DIExpression(), !503)
  %6 = load i32, ptr %4, align 4, !dbg !504
  %7 = load ptr, ptr %3, align 8, !dbg !505
  %8 = getelementptr inbounds %struct.vatomic32_s, ptr %7, i32 0, i32 0, !dbg !506
  %9 = call i32 asm sideeffect "ldar ${0:w}, $2\0Acmp ${0:w}, ${1:w}\0Ab.ne 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldaxr ${0:w}, $2\0Acmp ${0:w},  ${1:w}\0Ab.eq 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(i32 %6, ptr elementtype(i32) %8) #4, !dbg !507, !srcloc !508
  store i32 %9, ptr %5, align 4, !dbg !507
  %10 = load i32, ptr %5, align 4, !dbg !509
  ret i32 %10, !dbg !510
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !511 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !512, !DIExpression(), !513)
    #dbg_declare(ptr %3, !514, !DIExpression(), !515)
  %4 = load ptr, ptr %2, align 8, !dbg !516
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !517
  %6 = call i32 asm sideeffect "ldr ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #4, !dbg !518, !srcloc !519
  store i32 %6, ptr %3, align 4, !dbg !518
  %7 = load i32, ptr %3, align 4, !dbg !520
  ret i32 %7, !dbg !521
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !522 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !525, !DIExpression(), !526)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !527, !DIExpression(), !528)
  %5 = load i32, ptr %4, align 4, !dbg !529
  %6 = load ptr, ptr %3, align 8, !dbg !530
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !531
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #4, !dbg !532, !srcloc !533
  ret void, !dbg !534
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic_fence_acq() #0 !dbg !535 {
  call void asm sideeffect "dmb ishld", "~{memory}"() #4, !dbg !536, !srcloc !537
  ret void, !dbg !538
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
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/seqlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "fe4d4b53ee3a26d2d053954e6ad9dee4")
!4 = !{!5, !6, !13}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 26, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !11, line: 42, baseType: !12)
!11 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !14)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !15, line: 79, baseType: !16)
!15 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!16 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!17 = !{!0, !18, !25, !30, !36, !41, !43, !48, !50, !52, !54, !60, !65, !70, !75, !80, !85}
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !20, line: 45, type: !21, isLocal: true, isDefinition: true)
!20 = !DIFile(filename: "libvsync/test/spinlock/seqlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "fe4d4b53ee3a26d2d053954e6ad9dee4")
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 56, elements: !23)
!22 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 7)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !20, line: 45, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 304, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 38)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !20, line: 45, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 208, elements: !34)
!33 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!34 = !{!35}
!35 = !DISubrange(count: 26)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !20, line: 46, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 136, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 17)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !20, line: 55, type: !21, isLocal: true, isDefinition: true)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(scope: null, file: !20, line: 55, type: !45, isLocal: true, isDefinition: true)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 128, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 16)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !20, line: 56, type: !21, isLocal: true, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !20, line: 18, type: !6, isLocal: false, isDefinition: true)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !20, line: 19, type: !6, isLocal: false, isDefinition: true)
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
!95 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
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
!107 = distinct !DISubprogram(name: "init", scope: !108, file: !108, line: 59, type: !109, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!108 = !DIFile(filename: "libvsync/test/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "90c8963b4d7f6f3d010798e5c37e672f")
!109 = !DISubroutineType(types: !110)
!110 = !{null}
!111 = !DILocation(line: 61, column: 1, scope: !107)
!112 = distinct !DISubprogram(name: "post", scope: !108, file: !108, line: 68, type: !109, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!113 = !DILocation(line: 70, column: 1, scope: !112)
!114 = distinct !DISubprogram(name: "check", scope: !108, file: !108, line: 86, type: !109, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!115 = !DILocation(line: 88, column: 1, scope: !114)
!116 = distinct !DISubprogram(name: "writer_acquire", scope: !108, file: !108, line: 90, type: !117, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!117 = !DISubroutineType(types: !118)
!118 = !{null, !6}
!119 = !{}
!120 = !DILocalVariable(name: "tid", arg: 1, scope: !116, file: !108, line: 90, type: !6)
!121 = !DILocation(line: 90, column: 26, scope: !116)
!122 = !DILocation(line: 92, column: 5, scope: !116)
!123 = !DILocation(line: 92, column: 5, scope: !124)
!124 = distinct !DILexicalBlock(scope: !116, file: !108, line: 92, column: 5)
!125 = !DILocation(line: 92, column: 5, scope: !126)
!126 = distinct !DILexicalBlock(scope: !124, file: !108, line: 92, column: 5)
!127 = !DILocation(line: 92, column: 5, scope: !128)
!128 = distinct !DILexicalBlock(scope: !126, file: !108, line: 92, column: 5)
!129 = !DILocation(line: 93, column: 1, scope: !116)
!130 = distinct !DISubprogram(name: "writer_release", scope: !108, file: !108, line: 95, type: !117, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!131 = !DILocalVariable(name: "tid", arg: 1, scope: !130, file: !108, line: 95, type: !6)
!132 = !DILocation(line: 95, column: 26, scope: !130)
!133 = !DILocation(line: 97, column: 5, scope: !130)
!134 = !DILocation(line: 97, column: 5, scope: !135)
!135 = distinct !DILexicalBlock(scope: !130, file: !108, line: 97, column: 5)
!136 = !DILocation(line: 97, column: 5, scope: !137)
!137 = distinct !DILexicalBlock(scope: !135, file: !108, line: 97, column: 5)
!138 = !DILocation(line: 97, column: 5, scope: !139)
!139 = distinct !DILexicalBlock(scope: !137, file: !108, line: 97, column: 5)
!140 = !DILocation(line: 98, column: 1, scope: !130)
!141 = distinct !DISubprogram(name: "reader_acquire", scope: !108, file: !108, line: 100, type: !117, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!142 = !DILocalVariable(name: "tid", arg: 1, scope: !141, file: !108, line: 100, type: !6)
!143 = !DILocation(line: 100, column: 26, scope: !141)
!144 = !DILocation(line: 102, column: 5, scope: !141)
!145 = !DILocation(line: 102, column: 5, scope: !146)
!146 = distinct !DILexicalBlock(scope: !141, file: !108, line: 102, column: 5)
!147 = !DILocation(line: 102, column: 5, scope: !148)
!148 = distinct !DILexicalBlock(scope: !146, file: !108, line: 102, column: 5)
!149 = !DILocation(line: 102, column: 5, scope: !150)
!150 = distinct !DILexicalBlock(scope: !148, file: !108, line: 102, column: 5)
!151 = !DILocation(line: 103, column: 1, scope: !141)
!152 = distinct !DISubprogram(name: "reader_release", scope: !108, file: !108, line: 105, type: !117, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!153 = !DILocalVariable(name: "tid", arg: 1, scope: !152, file: !108, line: 105, type: !6)
!154 = !DILocation(line: 105, column: 26, scope: !152)
!155 = !DILocation(line: 107, column: 5, scope: !152)
!156 = !DILocation(line: 107, column: 5, scope: !157)
!157 = distinct !DILexicalBlock(scope: !152, file: !108, line: 107, column: 5)
!158 = !DILocation(line: 107, column: 5, scope: !159)
!159 = distinct !DILexicalBlock(scope: !157, file: !108, line: 107, column: 5)
!160 = !DILocation(line: 107, column: 5, scope: !161)
!161 = distinct !DILexicalBlock(scope: !159, file: !108, line: 107, column: 5)
!162 = !DILocation(line: 108, column: 1, scope: !152)
!163 = distinct !DISubprogram(name: "main", scope: !108, file: !108, line: 162, type: !164, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!164 = !DISubroutineType(types: !165)
!165 = !{!166}
!166 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!167 = !DILocalVariable(name: "t", scope: !163, file: !108, line: 164, type: !168)
!168 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 256, elements: !171)
!169 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !170, line: 27, baseType: !16)
!170 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!171 = !{!172}
!172 = !DISubrange(count: 4)
!173 = !DILocation(line: 164, column: 15, scope: !163)
!174 = !DILocation(line: 171, column: 5, scope: !163)
!175 = !DILocalVariable(name: "i", scope: !176, file: !108, line: 173, type: !13)
!176 = distinct !DILexicalBlock(scope: !163, file: !108, line: 173, column: 5)
!177 = !DILocation(line: 173, column: 21, scope: !176)
!178 = !DILocation(line: 173, column: 10, scope: !176)
!179 = !DILocation(line: 173, column: 28, scope: !180)
!180 = distinct !DILexicalBlock(scope: !176, file: !108, line: 173, column: 5)
!181 = !DILocation(line: 173, column: 30, scope: !180)
!182 = !DILocation(line: 173, column: 5, scope: !176)
!183 = !DILocation(line: 174, column: 33, scope: !184)
!184 = distinct !DILexicalBlock(scope: !180, file: !108, line: 173, column: 47)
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
!195 = !DILocalVariable(name: "i", scope: !196, file: !108, line: 177, type: !13)
!196 = distinct !DILexicalBlock(scope: !163, file: !108, line: 177, column: 5)
!197 = !DILocation(line: 177, column: 21, scope: !196)
!198 = !DILocation(line: 177, column: 10, scope: !196)
!199 = !DILocation(line: 177, column: 35, scope: !200)
!200 = distinct !DILexicalBlock(scope: !196, file: !108, line: 177, column: 5)
!201 = !DILocation(line: 177, column: 37, scope: !200)
!202 = !DILocation(line: 177, column: 5, scope: !196)
!203 = !DILocation(line: 178, column: 33, scope: !204)
!204 = distinct !DILexicalBlock(scope: !200, file: !108, line: 177, column: 54)
!205 = !DILocation(line: 178, column: 31, scope: !204)
!206 = !DILocation(line: 178, column: 56, scope: !204)
!207 = !DILocation(line: 178, column: 48, scope: !204)
!208 = !DILocation(line: 178, column: 15, scope: !204)
!209 = !DILocation(line: 179, column: 5, scope: !204)
!210 = !DILocation(line: 177, column: 50, scope: !200)
!211 = !DILocation(line: 177, column: 5, scope: !200)
!212 = distinct !{!212, !202, !213, !194}
!213 = !DILocation(line: 179, column: 5, scope: !196)
!214 = !DILocation(line: 181, column: 5, scope: !163)
!215 = !DILocalVariable(name: "i", scope: !216, file: !108, line: 183, type: !13)
!216 = distinct !DILexicalBlock(scope: !163, file: !108, line: 183, column: 5)
!217 = !DILocation(line: 183, column: 21, scope: !216)
!218 = !DILocation(line: 183, column: 10, scope: !216)
!219 = !DILocation(line: 183, column: 28, scope: !220)
!220 = distinct !DILexicalBlock(scope: !216, file: !108, line: 183, column: 5)
!221 = !DILocation(line: 183, column: 30, scope: !220)
!222 = !DILocation(line: 183, column: 5, scope: !216)
!223 = !DILocation(line: 184, column: 30, scope: !224)
!224 = distinct !DILexicalBlock(scope: !220, file: !108, line: 183, column: 47)
!225 = !DILocation(line: 184, column: 28, scope: !224)
!226 = !DILocation(line: 184, column: 15, scope: !224)
!227 = !DILocation(line: 185, column: 5, scope: !224)
!228 = !DILocation(line: 183, column: 43, scope: !220)
!229 = !DILocation(line: 183, column: 5, scope: !220)
!230 = distinct !{!230, !222, !231, !194}
!231 = !DILocation(line: 185, column: 5, scope: !216)
!232 = !DILocation(line: 192, column: 5, scope: !163)
!233 = !DILocation(line: 193, column: 5, scope: !163)
!234 = !DILocation(line: 195, column: 5, scope: !163)
!235 = distinct !DISubprogram(name: "writer", scope: !108, file: !108, line: 141, type: !236, scopeLine: 142, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!236 = !DISubroutineType(types: !237)
!237 = !{!5, !5}
!238 = !DILocalVariable(name: "arg", arg: 1, scope: !235, file: !108, line: 141, type: !5)
!239 = !DILocation(line: 141, column: 14, scope: !235)
!240 = !DILocalVariable(name: "tid", scope: !235, file: !108, line: 143, type: !6)
!241 = !DILocation(line: 143, column: 15, scope: !235)
!242 = !DILocation(line: 143, column: 44, scope: !235)
!243 = !DILocation(line: 143, column: 32, scope: !235)
!244 = !DILocation(line: 143, column: 21, scope: !235)
!245 = !DILocation(line: 144, column: 20, scope: !235)
!246 = !DILocation(line: 144, column: 5, scope: !235)
!247 = !DILocation(line: 145, column: 15, scope: !235)
!248 = !DILocation(line: 145, column: 5, scope: !235)
!249 = !DILocation(line: 146, column: 20, scope: !235)
!250 = !DILocation(line: 146, column: 5, scope: !235)
!251 = !DILocation(line: 147, column: 5, scope: !235)
!252 = distinct !DISubprogram(name: "reader", scope: !108, file: !108, line: 151, type: !236, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!253 = !DILocalVariable(name: "arg", arg: 1, scope: !252, file: !108, line: 151, type: !5)
!254 = !DILocation(line: 151, column: 14, scope: !252)
!255 = !DILocalVariable(name: "tid", scope: !252, file: !108, line: 153, type: !6)
!256 = !DILocation(line: 153, column: 15, scope: !252)
!257 = !DILocation(line: 153, column: 44, scope: !252)
!258 = !DILocation(line: 153, column: 32, scope: !252)
!259 = !DILocation(line: 153, column: 21, scope: !252)
!260 = !DILocation(line: 154, column: 20, scope: !252)
!261 = !DILocation(line: 154, column: 5, scope: !252)
!262 = !DILocation(line: 155, column: 15, scope: !252)
!263 = !DILocation(line: 155, column: 5, scope: !252)
!264 = !DILocation(line: 156, column: 20, scope: !252)
!265 = !DILocation(line: 156, column: 5, scope: !252)
!266 = !DILocation(line: 158, column: 5, scope: !252)
!267 = distinct !DISubprogram(name: "fini", scope: !20, file: !20, line: 51, type: !109, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!268 = !DILocalVariable(name: "x", scope: !267, file: !20, line: 53, type: !6)
!269 = !DILocation(line: 53, column: 15, scope: !267)
!270 = !DILocation(line: 53, column: 19, scope: !267)
!271 = !DILocalVariable(name: "y", scope: !267, file: !20, line: 54, type: !6)
!272 = !DILocation(line: 54, column: 15, scope: !267)
!273 = !DILocation(line: 54, column: 19, scope: !267)
!274 = !DILocation(line: 55, column: 5, scope: !275)
!275 = distinct !DILexicalBlock(scope: !276, file: !20, line: 55, column: 5)
!276 = distinct !DILexicalBlock(scope: !267, file: !20, line: 55, column: 5)
!277 = !DILocation(line: 55, column: 5, scope: !276)
!278 = !DILocation(line: 56, column: 5, scope: !279)
!279 = distinct !DILexicalBlock(scope: !280, file: !20, line: 56, column: 5)
!280 = distinct !DILexicalBlock(scope: !267, file: !20, line: 56, column: 5)
!281 = !DILocation(line: 56, column: 5, scope: !280)
!282 = !DILocation(line: 57, column: 5, scope: !267)
!283 = !DILocation(line: 57, column: 5, scope: !284)
!284 = distinct !DILexicalBlock(scope: !267, file: !20, line: 57, column: 5)
!285 = !DILocation(line: 57, column: 5, scope: !286)
!286 = distinct !DILexicalBlock(scope: !284, file: !20, line: 57, column: 5)
!287 = !DILocation(line: 57, column: 5, scope: !288)
!288 = distinct !DILexicalBlock(scope: !286, file: !20, line: 57, column: 5)
!289 = !DILocation(line: 57, column: 5, scope: !290)
!290 = distinct !DILexicalBlock(scope: !288, file: !20, line: 57, column: 5)
!291 = !DILocation(line: 58, column: 1, scope: !267)
!292 = distinct !DISubprogram(name: "writer_cs", scope: !20, file: !20, line: 22, type: !117, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!293 = !DILocalVariable(name: "tid", arg: 1, scope: !292, file: !20, line: 22, type: !6)
!294 = !DILocation(line: 22, column: 21, scope: !292)
!295 = !DILocation(line: 24, column: 5, scope: !292)
!296 = !DILocation(line: 25, column: 11, scope: !292)
!297 = !DILocation(line: 26, column: 11, scope: !292)
!298 = !DILocation(line: 27, column: 5, scope: !292)
!299 = !DILocation(line: 28, column: 5, scope: !292)
!300 = !DILocation(line: 28, column: 5, scope: !301)
!301 = distinct !DILexicalBlock(scope: !292, file: !20, line: 28, column: 5)
!302 = !DILocation(line: 28, column: 5, scope: !303)
!303 = distinct !DILexicalBlock(scope: !301, file: !20, line: 28, column: 5)
!304 = !DILocation(line: 28, column: 5, scope: !305)
!305 = distinct !DILexicalBlock(scope: !303, file: !20, line: 28, column: 5)
!306 = !DILocation(line: 29, column: 1, scope: !292)
!307 = distinct !DISubprogram(name: "seqlock_acquire", scope: !56, file: !56, line: 81, type: !308, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!308 = !DISubroutineType(types: !309)
!309 = !{null, !310}
!310 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !90, size: 64)
!311 = !DILocalVariable(name: "seq", arg: 1, scope: !307, file: !56, line: 81, type: !310)
!312 = !DILocation(line: 81, column: 28, scope: !307)
!313 = !DILocalVariable(name: "count", scope: !307, file: !56, line: 83, type: !314)
!314 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqvalue_t", file: !56, line: 28, baseType: !6)
!315 = !DILocation(line: 83, column: 16, scope: !307)
!316 = !DILocalVariable(name: "o_count", scope: !307, file: !56, line: 84, type: !314)
!317 = !DILocation(line: 84, column: 16, scope: !307)
!318 = !DILocation(line: 86, column: 5, scope: !307)
!319 = !DILocation(line: 88, column: 37, scope: !320)
!320 = distinct !DILexicalBlock(scope: !307, file: !56, line: 86, column: 8)
!321 = !DILocation(line: 88, column: 17, scope: !320)
!322 = !DILocation(line: 88, column: 15, scope: !320)
!323 = !DILocation(line: 91, column: 42, scope: !320)
!324 = !DILocation(line: 91, column: 47, scope: !320)
!325 = !DILocation(line: 91, column: 57, scope: !320)
!326 = !DILocation(line: 91, column: 64, scope: !320)
!327 = !DILocation(line: 91, column: 70, scope: !320)
!328 = !DILocation(line: 91, column: 19, scope: !320)
!329 = !DILocation(line: 91, column: 17, scope: !320)
!330 = !DILocation(line: 94, column: 13, scope: !331)
!331 = distinct !DILexicalBlock(scope: !320, file: !56, line: 94, column: 13)
!332 = !DILocation(line: 94, column: 24, scope: !331)
!333 = !DILocation(line: 94, column: 21, scope: !331)
!334 = !DILocation(line: 94, column: 13, scope: !320)
!335 = !DILocation(line: 95, column: 13, scope: !336)
!336 = distinct !DILexicalBlock(scope: !331, file: !56, line: 94, column: 31)
!337 = !DILocation(line: 97, column: 5, scope: !320)
!338 = distinct !{!338, !318, !339}
!339 = !DILocation(line: 97, column: 18, scope: !307)
!340 = !DILocation(line: 99, column: 5, scope: !307)
!341 = !DILocation(line: 100, column: 1, scope: !307)
!342 = distinct !DISubprogram(name: "seqlock_release", scope: !56, file: !56, line: 113, type: !308, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!343 = !DILocalVariable(name: "seq", arg: 1, scope: !342, file: !56, line: 113, type: !310)
!344 = !DILocation(line: 113, column: 28, scope: !342)
!345 = !DILocalVariable(name: "cur_val", scope: !342, file: !56, line: 117, type: !314)
!346 = !DILocation(line: 117, column: 16, scope: !342)
!347 = !DILocation(line: 117, column: 46, scope: !342)
!348 = !DILocation(line: 117, column: 51, scope: !342)
!349 = !DILocation(line: 117, column: 26, scope: !342)
!350 = !DILocation(line: 118, column: 5, scope: !351)
!351 = distinct !DILexicalBlock(scope: !352, file: !56, line: 118, column: 5)
!352 = distinct !DILexicalBlock(scope: !342, file: !56, line: 118, column: 5)
!353 = !DILocation(line: 118, column: 5, scope: !352)
!354 = !DILocation(line: 119, column: 26, scope: !342)
!355 = !DILocation(line: 119, column: 31, scope: !342)
!356 = !DILocation(line: 119, column: 41, scope: !342)
!357 = !DILocation(line: 119, column: 49, scope: !342)
!358 = !DILocation(line: 119, column: 5, scope: !342)
!359 = !DILocation(line: 122, column: 1, scope: !342)
!360 = distinct !DISubprogram(name: "reader_cs", scope: !20, file: !20, line: 32, type: !117, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!361 = !DILocalVariable(name: "tid", arg: 1, scope: !360, file: !20, line: 32, type: !6)
!362 = !DILocation(line: 32, column: 21, scope: !360)
!363 = !DILocalVariable(name: "a", scope: !360, file: !20, line: 34, type: !6)
!364 = !DILocation(line: 34, column: 15, scope: !360)
!365 = !DILocalVariable(name: "b", scope: !360, file: !20, line: 35, type: !6)
!366 = !DILocation(line: 35, column: 15, scope: !360)
!367 = !DILocalVariable(name: "s", scope: !360, file: !20, line: 36, type: !314)
!368 = !DILocation(line: 36, column: 16, scope: !360)
!369 = !DILocation(line: 38, column: 5, scope: !360)
!370 = !DILocation(line: 39, column: 13, scope: !371)
!371 = distinct !DILexicalBlock(scope: !360, file: !20, line: 38, column: 14)
!372 = !DILocation(line: 39, column: 11, scope: !371)
!373 = !DILocation(line: 40, column: 13, scope: !371)
!374 = !DILocation(line: 40, column: 11, scope: !371)
!375 = !DILocation(line: 41, column: 13, scope: !371)
!376 = !DILocation(line: 41, column: 11, scope: !371)
!377 = !DILocation(line: 42, column: 5, scope: !371)
!378 = !DILocation(line: 43, column: 5, scope: !360)
!379 = distinct !{!379, !369, !378, !194}
!380 = !DILocation(line: 45, column: 5, scope: !381)
!381 = distinct !DILexicalBlock(scope: !382, file: !20, line: 45, column: 5)
!382 = distinct !DILexicalBlock(scope: !360, file: !20, line: 45, column: 5)
!383 = !DILocation(line: 45, column: 5, scope: !382)
!384 = !DILocation(line: 46, column: 5, scope: !385)
!385 = distinct !DILexicalBlock(scope: !386, file: !20, line: 46, column: 5)
!386 = distinct !DILexicalBlock(scope: !360, file: !20, line: 46, column: 5)
!387 = !DILocation(line: 46, column: 5, scope: !386)
!388 = !DILocation(line: 47, column: 5, scope: !360)
!389 = !DILocation(line: 47, column: 5, scope: !390)
!390 = distinct !DILexicalBlock(scope: !360, file: !20, line: 47, column: 5)
!391 = !DILocation(line: 47, column: 5, scope: !392)
!392 = distinct !DILexicalBlock(scope: !390, file: !20, line: 47, column: 5)
!393 = !DILocation(line: 47, column: 5, scope: !394)
!394 = distinct !DILexicalBlock(scope: !392, file: !20, line: 47, column: 5)
!395 = !DILocation(line: 47, column: 5, scope: !396)
!396 = distinct !DILexicalBlock(scope: !394, file: !20, line: 47, column: 5)
!397 = !DILocation(line: 47, column: 5, scope: !398)
!398 = distinct !DILexicalBlock(scope: !396, file: !20, line: 47, column: 5)
!399 = !DILocation(line: 48, column: 1, scope: !360)
!400 = distinct !DISubprogram(name: "seqlock_rbegin", scope: !56, file: !56, line: 137, type: !401, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!401 = !DISubroutineType(types: !402)
!402 = !{!314, !310}
!403 = !DILocalVariable(name: "seq", arg: 1, scope: !400, file: !56, line: 137, type: !310)
!404 = !DILocation(line: 137, column: 27, scope: !400)
!405 = !DILocation(line: 139, column: 32, scope: !400)
!406 = !DILocation(line: 139, column: 12, scope: !400)
!407 = !DILocation(line: 139, column: 5, scope: !400)
!408 = distinct !DISubprogram(name: "seqlock_rend", scope: !56, file: !56, line: 154, type: !409, scopeLine: 155, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!409 = !DISubroutineType(types: !410)
!410 = !{!411, !310, !314}
!411 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !412)
!412 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!413 = !DILocalVariable(name: "seq", arg: 1, scope: !408, file: !56, line: 154, type: !310)
!414 = !DILocation(line: 154, column: 25, scope: !408)
!415 = !DILocalVariable(name: "sv", arg: 2, scope: !408, file: !56, line: 154, type: !314)
!416 = !DILocation(line: 154, column: 41, scope: !408)
!417 = !DILocation(line: 156, column: 5, scope: !418)
!418 = distinct !DILexicalBlock(scope: !419, file: !56, line: 156, column: 5)
!419 = distinct !DILexicalBlock(scope: !408, file: !56, line: 156, column: 5)
!420 = !DILocation(line: 156, column: 5, scope: !419)
!421 = !DILocation(line: 157, column: 5, scope: !408)
!422 = !DILocation(line: 160, column: 32, scope: !408)
!423 = !DILocation(line: 160, column: 37, scope: !408)
!424 = !DILocation(line: 160, column: 12, scope: !408)
!425 = !DILocation(line: 160, column: 50, scope: !408)
!426 = !DILocation(line: 160, column: 47, scope: !408)
!427 = !DILocation(line: 160, column: 5, scope: !408)
!428 = distinct !DISubprogram(name: "_seqlock_await_even", scope: !56, file: !56, line: 48, type: !401, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!429 = !DILocalVariable(name: "seq", arg: 1, scope: !428, file: !56, line: 48, type: !310)
!430 = !DILocation(line: 48, column: 32, scope: !428)
!431 = !DILocalVariable(name: "count", scope: !428, file: !56, line: 50, type: !314)
!432 = !DILocation(line: 50, column: 16, scope: !428)
!433 = !DILocation(line: 50, column: 44, scope: !428)
!434 = !DILocation(line: 50, column: 49, scope: !428)
!435 = !DILocation(line: 50, column: 24, scope: !428)
!436 = !DILocation(line: 51, column: 5, scope: !428)
!437 = !DILocation(line: 51, column: 12, scope: !428)
!438 = !DILocation(line: 52, column: 42, scope: !439)
!439 = distinct !DILexicalBlock(scope: !428, file: !56, line: 51, column: 28)
!440 = !DILocation(line: 52, column: 47, scope: !439)
!441 = !DILocation(line: 52, column: 57, scope: !439)
!442 = !DILocation(line: 52, column: 17, scope: !439)
!443 = !DILocation(line: 52, column: 15, scope: !439)
!444 = distinct !{!444, !436, !445, !194}
!445 = !DILocation(line: 53, column: 5, scope: !428)
!446 = !DILocation(line: 54, column: 5, scope: !447)
!447 = distinct !DILexicalBlock(scope: !448, file: !56, line: 54, column: 5)
!448 = distinct !DILexicalBlock(scope: !428, file: !56, line: 54, column: 5)
!449 = !DILocation(line: 54, column: 5, scope: !448)
!450 = !DILocation(line: 55, column: 12, scope: !428)
!451 = !DILocation(line: 55, column: 5, scope: !428)
!452 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !453, file: !453, line: 312, type: !454, scopeLine: 313, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!453 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "454687bdc8d75c64732d9fde9a8a30a0")
!454 = !DISubroutineType(types: !455)
!455 = !{!6, !456, !6, !6}
!456 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 64)
!457 = !DILocalVariable(name: "a", arg: 1, scope: !452, file: !453, line: 312, type: !456)
!458 = !DILocation(line: 312, column: 36, scope: !452)
!459 = !DILocalVariable(name: "e", arg: 2, scope: !452, file: !453, line: 312, type: !6)
!460 = !DILocation(line: 312, column: 49, scope: !452)
!461 = !DILocalVariable(name: "v", arg: 3, scope: !452, file: !453, line: 312, type: !6)
!462 = !DILocation(line: 312, column: 62, scope: !452)
!463 = !DILocalVariable(name: "oldv", scope: !452, file: !453, line: 314, type: !6)
!464 = !DILocation(line: 314, column: 15, scope: !452)
!465 = !DILocalVariable(name: "tmp", scope: !452, file: !453, line: 315, type: !6)
!466 = !DILocation(line: 315, column: 15, scope: !452)
!467 = !DILocation(line: 326, column: 22, scope: !452)
!468 = !DILocation(line: 326, column: 36, scope: !452)
!469 = !DILocation(line: 326, column: 48, scope: !452)
!470 = !DILocation(line: 326, column: 51, scope: !452)
!471 = !DILocation(line: 316, column: 5, scope: !452)
!472 = !{i64 461192, i64 461226, i64 461241, i64 461274, i64 461308, i64 461328, i64 461370, i64 461399}
!473 = !DILocation(line: 328, column: 12, scope: !452)
!474 = !DILocation(line: 328, column: 5, scope: !452)
!475 = distinct !DISubprogram(name: "vatomic_fence_rel", scope: !476, file: !476, line: 51, type: !109, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!476 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fdf32aac19644e8cdd66098661af228a")
!477 = !DILocation(line: 53, column: 5, scope: !475)
!478 = !{i64 394748}
!479 = !DILocation(line: 54, column: 1, scope: !475)
!480 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !476, file: !476, line: 86, type: !481, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!481 = !DISubroutineType(types: !482)
!482 = !{!6, !483}
!483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !484, size: 64)
!484 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !94)
!485 = !DILocalVariable(name: "a", arg: 1, scope: !480, file: !476, line: 86, type: !483)
!486 = !DILocation(line: 86, column: 39, scope: !480)
!487 = !DILocalVariable(name: "val", scope: !480, file: !476, line: 88, type: !6)
!488 = !DILocation(line: 88, column: 15, scope: !480)
!489 = !DILocation(line: 91, column: 32, scope: !480)
!490 = !DILocation(line: 91, column: 35, scope: !480)
!491 = !DILocation(line: 89, column: 5, scope: !480)
!492 = !{i64 395785}
!493 = !DILocation(line: 93, column: 12, scope: !480)
!494 = !DILocation(line: 93, column: 5, scope: !480)
!495 = distinct !DISubprogram(name: "vatomic32_await_neq_acq", scope: !476, file: !476, line: 664, type: !496, scopeLine: 665, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!496 = !DISubroutineType(types: !497)
!497 = !{!6, !483, !6}
!498 = !DILocalVariable(name: "a", arg: 1, scope: !495, file: !476, line: 664, type: !483)
!499 = !DILocation(line: 664, column: 44, scope: !495)
!500 = !DILocalVariable(name: "v", arg: 2, scope: !495, file: !476, line: 664, type: !6)
!501 = !DILocation(line: 664, column: 57, scope: !495)
!502 = !DILocalVariable(name: "val", scope: !495, file: !476, line: 666, type: !6)
!503 = !DILocation(line: 666, column: 15, scope: !495)
!504 = !DILocation(line: 680, column: 21, scope: !495)
!505 = !DILocation(line: 680, column: 33, scope: !495)
!506 = !DILocation(line: 680, column: 36, scope: !495)
!507 = !DILocation(line: 667, column: 5, scope: !495)
!508 = !{i64 412325, i64 412357, i64 412390, i64 412410, i64 412427, i64 412448, i64 412463, i64 412479, i64 412511, i64 412545, i64 412565}
!509 = !DILocation(line: 682, column: 12, scope: !495)
!510 = !DILocation(line: 682, column: 5, scope: !495)
!511 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !476, file: !476, line: 102, type: !481, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!512 = !DILocalVariable(name: "a", arg: 1, scope: !511, file: !476, line: 102, type: !483)
!513 = !DILocation(line: 102, column: 39, scope: !511)
!514 = !DILocalVariable(name: "val", scope: !511, file: !476, line: 104, type: !6)
!515 = !DILocation(line: 104, column: 15, scope: !511)
!516 = !DILocation(line: 107, column: 32, scope: !511)
!517 = !DILocation(line: 107, column: 35, scope: !511)
!518 = !DILocation(line: 105, column: 5, scope: !511)
!519 = !{i64 396287}
!520 = !DILocation(line: 109, column: 12, scope: !511)
!521 = !DILocation(line: 109, column: 5, scope: !511)
!522 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !476, file: !476, line: 228, type: !523, scopeLine: 229, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!523 = !DISubroutineType(types: !524)
!524 = !{null, !456, !6}
!525 = !DILocalVariable(name: "a", arg: 1, scope: !522, file: !476, line: 228, type: !456)
!526 = !DILocation(line: 228, column: 34, scope: !522)
!527 = !DILocalVariable(name: "v", arg: 2, scope: !522, file: !476, line: 228, type: !6)
!528 = !DILocation(line: 228, column: 47, scope: !522)
!529 = !DILocation(line: 232, column: 32, scope: !522)
!530 = !DILocation(line: 232, column: 44, scope: !522)
!531 = !DILocation(line: 232, column: 47, scope: !522)
!532 = !DILocation(line: 230, column: 5, scope: !522)
!533 = !{i64 400201}
!534 = !DILocation(line: 234, column: 1, scope: !522)
!535 = distinct !DISubprogram(name: "vatomic_fence_acq", scope: !476, file: !476, line: 43, type: !109, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!536 = !DILocation(line: 45, column: 5, scope: !535)
!537 = !{i64 394590}
!538 = !DILocation(line: 46, column: 1, scope: !535)
