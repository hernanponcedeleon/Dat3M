; ModuleID = 'benchmarks/ck/ebr.c'
source_filename = "benchmarks/ck/ebr.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.ck_epoch = type { i32, i32, %struct.ck_stack }
%struct.ck_stack = type { ptr, ptr }
%struct.ck_epoch_record = type { %struct.ck_stack_entry, ptr, i32, i32, i32, [36 x i8], %struct.anon, i32, i32, i32, ptr, [4 x %struct.ck_stack], [24 x i8] }
%struct.ck_stack_entry = type { ptr }
%struct.anon = type { [2 x %struct.ck_epoch_ref] }
%struct.ck_epoch_ref = type { i32, i32 }
%struct.ck_epoch_section = type { i32 }
%struct.ck_epoch_entry = type { ptr, %struct.ck_stack_entry }

@stack_epoch = internal global %struct.ck_epoch zeroinitializer, align 8, !dbg !0
@records = dso_local global [4 x %struct.ck_epoch_record] zeroinitializer, align 64, !dbg !80
@.str = private unnamed_addr constant [41 x i8] c"!(local_epoch == 1 && global_epoch == 3)\00", align 1, !dbg !83
@.str.1 = private unnamed_addr constant [20 x i8] c"benchmarks/ck/ebr.c\00", align 1, !dbg !88
@__PRETTY_FUNCTION__.thread = private unnamed_addr constant [21 x i8] c"void *thread(void *)\00", align 1, !dbg !93

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i1 @_ck_epoch_delref(ptr noundef %0, ptr noundef %1) #0 !dbg !108 {
  %3 = alloca i1, align 1
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !117, !DIExpression(), !118)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !119, !DIExpression(), !120)
    #dbg_declare(ptr %6, !121, !DIExpression(), !123)
    #dbg_declare(ptr %7, !124, !DIExpression(), !125)
    #dbg_declare(ptr %8, !126, !DIExpression(), !127)
  %9 = load ptr, ptr %5, align 8, !dbg !128
  %10 = getelementptr inbounds %struct.ck_epoch_section, ptr %9, i32 0, i32 0, !dbg !129
  %11 = load i32, ptr %10, align 4, !dbg !129
  store i32 %11, ptr %8, align 4, !dbg !127
  %12 = load ptr, ptr %4, align 8, !dbg !130
  %13 = getelementptr inbounds %struct.ck_epoch_record, ptr %12, i32 0, i32 6, !dbg !131
  %14 = getelementptr inbounds %struct.anon, ptr %13, i32 0, i32 0, !dbg !132
  %15 = load i32, ptr %8, align 4, !dbg !133
  %16 = zext i32 %15 to i64, !dbg !130
  %17 = getelementptr inbounds [2 x %struct.ck_epoch_ref], ptr %14, i64 0, i64 %16, !dbg !130
  store ptr %17, ptr %6, align 8, !dbg !134
  %18 = load ptr, ptr %6, align 8, !dbg !135
  %19 = getelementptr inbounds %struct.ck_epoch_ref, ptr %18, i32 0, i32 1, !dbg !136
  %20 = load i32, ptr %19, align 4, !dbg !137
  %21 = add i32 %20, -1, !dbg !137
  store i32 %21, ptr %19, align 4, !dbg !137
  %22 = load ptr, ptr %6, align 8, !dbg !138
  %23 = getelementptr inbounds %struct.ck_epoch_ref, ptr %22, i32 0, i32 1, !dbg !140
  %24 = load i32, ptr %23, align 4, !dbg !140
  %25 = icmp ugt i32 %24, 0, !dbg !141
  br i1 %25, label %26, label %27, !dbg !142

26:                                               ; preds = %2
  store i1 false, ptr %3, align 1, !dbg !143
  br label %56, !dbg !143

27:                                               ; preds = %2
  %28 = load ptr, ptr %4, align 8, !dbg !144
  %29 = getelementptr inbounds %struct.ck_epoch_record, ptr %28, i32 0, i32 6, !dbg !145
  %30 = getelementptr inbounds %struct.anon, ptr %29, i32 0, i32 0, !dbg !146
  %31 = load i32, ptr %8, align 4, !dbg !147
  %32 = add i32 %31, 1, !dbg !148
  %33 = and i32 %32, 1, !dbg !149
  %34 = zext i32 %33 to i64, !dbg !144
  %35 = getelementptr inbounds [2 x %struct.ck_epoch_ref], ptr %30, i64 0, i64 %34, !dbg !144
  store ptr %35, ptr %7, align 8, !dbg !150
  %36 = load ptr, ptr %7, align 8, !dbg !151
  %37 = getelementptr inbounds %struct.ck_epoch_ref, ptr %36, i32 0, i32 1, !dbg !153
  %38 = load i32, ptr %37, align 4, !dbg !153
  %39 = icmp ugt i32 %38, 0, !dbg !154
  br i1 %39, label %40, label %55, !dbg !155

40:                                               ; preds = %27
  %41 = load ptr, ptr %6, align 8, !dbg !156
  %42 = getelementptr inbounds %struct.ck_epoch_ref, ptr %41, i32 0, i32 0, !dbg !157
  %43 = load i32, ptr %42, align 4, !dbg !157
  %44 = load ptr, ptr %7, align 8, !dbg !158
  %45 = getelementptr inbounds %struct.ck_epoch_ref, ptr %44, i32 0, i32 0, !dbg !159
  %46 = load i32, ptr %45, align 4, !dbg !159
  %47 = sub i32 %43, %46, !dbg !160
  %48 = icmp slt i32 %47, 0, !dbg !161
  br i1 %48, label %49, label %55, !dbg !162

49:                                               ; preds = %40
  %50 = load ptr, ptr %4, align 8, !dbg !163
  %51 = getelementptr inbounds %struct.ck_epoch_record, ptr %50, i32 0, i32 3, !dbg !163
  %52 = load ptr, ptr %7, align 8, !dbg !163
  %53 = getelementptr inbounds %struct.ck_epoch_ref, ptr %52, i32 0, i32 0, !dbg !163
  %54 = load i32, ptr %53, align 4, !dbg !163
  call void @ck_pr_md_store_uint(ptr noundef %51, i32 noundef %54), !dbg !163
  br label %55, !dbg !165

55:                                               ; preds = %49, %40, %27
  store i1 true, ptr %3, align 1, !dbg !166
  br label %56, !dbg !166

56:                                               ; preds = %55, %26
  %57 = load i1, ptr %3, align 1, !dbg !167
  ret i1 %57, !dbg !167
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !168 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !172, !DIExpression(), !173)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !174, !DIExpression(), !173)
  %5 = load ptr, ptr %3, align 8, !dbg !173
  %6 = load ptr, ptr %3, align 8, !dbg !173
  %7 = load i32, ptr %4, align 4, !dbg !173
  call void asm sideeffect "str ${2:w}, [$1]", "=*m,r,r,~{memory}"(ptr elementtype(i32) %5, ptr %6, i32 %7) #5, !dbg !173, !srcloc !175
  ret void, !dbg !173
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @_ck_epoch_addref(ptr noundef %0, ptr noundef %1) #0 !dbg !176 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !179, !DIExpression(), !180)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !181, !DIExpression(), !182)
    #dbg_declare(ptr %5, !183, !DIExpression(), !184)
  %10 = load ptr, ptr %3, align 8, !dbg !185
  %11 = getelementptr inbounds %struct.ck_epoch_record, ptr %10, i32 0, i32 1, !dbg !186
  %12 = load ptr, ptr %11, align 8, !dbg !186
  store ptr %12, ptr %5, align 8, !dbg !184
    #dbg_declare(ptr %6, !187, !DIExpression(), !188)
    #dbg_declare(ptr %7, !189, !DIExpression(), !190)
    #dbg_declare(ptr %8, !191, !DIExpression(), !192)
  %13 = load ptr, ptr %5, align 8, !dbg !193
  %14 = getelementptr inbounds %struct.ck_epoch, ptr %13, i32 0, i32 0, !dbg !193
  %15 = call i32 @ck_pr_md_load_uint(ptr noundef %14), !dbg !193
  store i32 %15, ptr %7, align 4, !dbg !194
  %16 = load i32, ptr %7, align 4, !dbg !195
  %17 = and i32 %16, 1, !dbg !196
  store i32 %17, ptr %8, align 4, !dbg !197
  %18 = load ptr, ptr %3, align 8, !dbg !198
  %19 = getelementptr inbounds %struct.ck_epoch_record, ptr %18, i32 0, i32 6, !dbg !199
  %20 = getelementptr inbounds %struct.anon, ptr %19, i32 0, i32 0, !dbg !200
  %21 = load i32, ptr %8, align 4, !dbg !201
  %22 = zext i32 %21 to i64, !dbg !198
  %23 = getelementptr inbounds [2 x %struct.ck_epoch_ref], ptr %20, i64 0, i64 %22, !dbg !198
  store ptr %23, ptr %6, align 8, !dbg !202
  %24 = load ptr, ptr %6, align 8, !dbg !203
  %25 = getelementptr inbounds %struct.ck_epoch_ref, ptr %24, i32 0, i32 1, !dbg !205
  %26 = load i32, ptr %25, align 4, !dbg !206
  %27 = add i32 %26, 1, !dbg !206
  store i32 %27, ptr %25, align 4, !dbg !206
  %28 = icmp eq i32 %26, 0, !dbg !207
  br i1 %28, label %29, label %47, !dbg !208

29:                                               ; preds = %2
    #dbg_declare(ptr %9, !209, !DIExpression(), !211)
  %30 = load ptr, ptr %3, align 8, !dbg !212
  %31 = getelementptr inbounds %struct.ck_epoch_record, ptr %30, i32 0, i32 6, !dbg !213
  %32 = getelementptr inbounds %struct.anon, ptr %31, i32 0, i32 0, !dbg !214
  %33 = load i32, ptr %8, align 4, !dbg !215
  %34 = add i32 %33, 1, !dbg !216
  %35 = and i32 %34, 1, !dbg !217
  %36 = zext i32 %35 to i64, !dbg !212
  %37 = getelementptr inbounds [2 x %struct.ck_epoch_ref], ptr %32, i64 0, i64 %36, !dbg !212
  store ptr %37, ptr %9, align 8, !dbg !218
  %38 = load ptr, ptr %9, align 8, !dbg !219
  %39 = getelementptr inbounds %struct.ck_epoch_ref, ptr %38, i32 0, i32 1, !dbg !221
  %40 = load i32, ptr %39, align 4, !dbg !221
  %41 = icmp ugt i32 %40, 0, !dbg !222
  br i1 %41, label %42, label %43, !dbg !223

42:                                               ; preds = %29
  call void @ck_pr_fence_acqrel(), !dbg !224
  br label %43, !dbg !224

43:                                               ; preds = %42, %29
  %44 = load i32, ptr %7, align 4, !dbg !225
  %45 = load ptr, ptr %6, align 8, !dbg !226
  %46 = getelementptr inbounds %struct.ck_epoch_ref, ptr %45, i32 0, i32 0, !dbg !227
  store i32 %44, ptr %46, align 4, !dbg !228
  br label %47, !dbg !229

47:                                               ; preds = %43, %2
  %48 = load i32, ptr %8, align 4, !dbg !230
  %49 = load ptr, ptr %4, align 8, !dbg !231
  %50 = getelementptr inbounds %struct.ck_epoch_section, ptr %49, i32 0, i32 0, !dbg !232
  store i32 %48, ptr %50, align 4, !dbg !233
  ret void, !dbg !234
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ck_pr_md_load_uint(ptr noundef %0) #0 !dbg !235 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !240, !DIExpression(), !241)
    #dbg_declare(ptr %3, !242, !DIExpression(), !241)
  store i64 0, ptr %3, align 8, !dbg !241
  %4 = load ptr, ptr %2, align 8, !dbg !241
  %5 = call i64 asm sideeffect "ldr ${0:w}, [$1]\0A", "=r,r,~{memory}"(ptr %4) #5, !dbg !241, !srcloc !244
  store i64 %5, ptr %3, align 8, !dbg !241
  %6 = load i64, ptr %3, align 8, !dbg !241
  %7 = trunc i64 %6 to i32, !dbg !241
  ret i32 %7, !dbg !241
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_acqrel() #0 !dbg !245 {
  call void @ck_pr_fence_strict_acqrel(), !dbg !249
  ret void, !dbg !249
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @ck_epoch_init(ptr noundef %0) #0 !dbg !250 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !253, !DIExpression(), !254)
  %3 = load ptr, ptr %2, align 8, !dbg !255
  %4 = getelementptr inbounds %struct.ck_epoch, ptr %3, i32 0, i32 2, !dbg !256
  call void @ck_stack_init(ptr noundef %4), !dbg !257
  %5 = load ptr, ptr %2, align 8, !dbg !258
  %6 = getelementptr inbounds %struct.ck_epoch, ptr %5, i32 0, i32 0, !dbg !259
  store i32 1, ptr %6, align 8, !dbg !260
  %7 = load ptr, ptr %2, align 8, !dbg !261
  %8 = getelementptr inbounds %struct.ck_epoch, ptr %7, i32 0, i32 1, !dbg !262
  store i32 0, ptr %8, align 4, !dbg !263
  call void @ck_pr_fence_store(), !dbg !264
  ret void, !dbg !265
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_stack_init(ptr noundef %0) #0 !dbg !266 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !270, !DIExpression(), !271)
  %3 = load ptr, ptr %2, align 8, !dbg !272
  %4 = getelementptr inbounds %struct.ck_stack, ptr %3, i32 0, i32 0, !dbg !273
  store ptr null, ptr %4, align 8, !dbg !274
  %5 = load ptr, ptr %2, align 8, !dbg !275
  %6 = getelementptr inbounds %struct.ck_stack, ptr %5, i32 0, i32 1, !dbg !276
  store ptr null, ptr %6, align 8, !dbg !277
  ret void, !dbg !278
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_store() #0 !dbg !279 {
  call void @ck_pr_fence_strict_store(), !dbg !280
  ret void, !dbg !280
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @ck_epoch_recycle(ptr noundef %0, ptr noundef %1) #0 !dbg !281 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !284, !DIExpression(), !285)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !286, !DIExpression(), !287)
    #dbg_declare(ptr %6, !288, !DIExpression(), !289)
    #dbg_declare(ptr %7, !290, !DIExpression(), !292)
    #dbg_declare(ptr %8, !293, !DIExpression(), !294)
  %9 = load ptr, ptr %4, align 8, !dbg !295
  %10 = getelementptr inbounds %struct.ck_epoch, ptr %9, i32 0, i32 1, !dbg !295
  %11 = call i32 @ck_pr_md_load_uint(ptr noundef %10), !dbg !295
  %12 = icmp eq i32 %11, 0, !dbg !297
  br i1 %12, label %13, label %14, !dbg !298

13:                                               ; preds = %2
  store ptr null, ptr %3, align 8, !dbg !299
  br label %49, !dbg !299

14:                                               ; preds = %2
  %15 = load ptr, ptr %4, align 8, !dbg !300
  %16 = getelementptr inbounds %struct.ck_epoch, ptr %15, i32 0, i32 2, !dbg !300
  %17 = getelementptr inbounds %struct.ck_stack, ptr %16, i32 0, i32 0, !dbg !300
  %18 = load ptr, ptr %17, align 8, !dbg !300
  store ptr %18, ptr %7, align 8, !dbg !300
  br label %19, !dbg !300

19:                                               ; preds = %44, %14
  %20 = load ptr, ptr %7, align 8, !dbg !302
  %21 = icmp ne ptr %20, null, !dbg !302
  br i1 %21, label %22, label %48, !dbg !300

22:                                               ; preds = %19
  %23 = load ptr, ptr %7, align 8, !dbg !304
  %24 = call ptr @ck_epoch_record_container(ptr noundef %23), !dbg !306
  store ptr %24, ptr %6, align 8, !dbg !307
  %25 = load ptr, ptr %6, align 8, !dbg !308
  %26 = getelementptr inbounds %struct.ck_epoch_record, ptr %25, i32 0, i32 2, !dbg !308
  %27 = call i32 @ck_pr_md_load_uint(ptr noundef %26), !dbg !308
  %28 = icmp eq i32 %27, 1, !dbg !310
  br i1 %28, label %29, label %43, !dbg !311

29:                                               ; preds = %22
  call void @ck_pr_fence_load(), !dbg !312
  %30 = load ptr, ptr %6, align 8, !dbg !314
  %31 = getelementptr inbounds %struct.ck_epoch_record, ptr %30, i32 0, i32 2, !dbg !315
  %32 = call i32 @ck_pr_fas_uint(ptr noundef %31, i32 noundef 0), !dbg !316
  store i32 %32, ptr %8, align 4, !dbg !317
  %33 = load i32, ptr %8, align 4, !dbg !318
  %34 = icmp eq i32 %33, 1, !dbg !320
  br i1 %34, label %35, label %42, !dbg !321

35:                                               ; preds = %29
  %36 = load ptr, ptr %4, align 8, !dbg !322
  %37 = getelementptr inbounds %struct.ck_epoch, ptr %36, i32 0, i32 1, !dbg !324
  call void @ck_pr_dec_uint(ptr noundef %37), !dbg !325
  %38 = load ptr, ptr %6, align 8, !dbg !326
  %39 = getelementptr inbounds %struct.ck_epoch_record, ptr %38, i32 0, i32 10, !dbg !326
  %40 = load ptr, ptr %5, align 8, !dbg !326
  call void @ck_pr_md_store_ptr(ptr noundef %39, ptr noundef %40), !dbg !326
  %41 = load ptr, ptr %6, align 8, !dbg !327
  store ptr %41, ptr %3, align 8, !dbg !328
  br label %49, !dbg !328

42:                                               ; preds = %29
  br label %43, !dbg !329

43:                                               ; preds = %42, %22
  br label %44, !dbg !330

44:                                               ; preds = %43
  %45 = load ptr, ptr %7, align 8, !dbg !302
  %46 = getelementptr inbounds %struct.ck_stack_entry, ptr %45, i32 0, i32 0, !dbg !302
  %47 = load ptr, ptr %46, align 8, !dbg !302
  store ptr %47, ptr %7, align 8, !dbg !302
  br label %19, !dbg !302, !llvm.loop !331

48:                                               ; preds = %19
  store ptr null, ptr %3, align 8, !dbg !334
  br label %49, !dbg !334

49:                                               ; preds = %48, %35, %13
  %50 = load ptr, ptr %3, align 8, !dbg !335
  ret ptr %50, !dbg !335
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_epoch_record_container(ptr noundef %0) #0 !dbg !336 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !339, !DIExpression(), !340)
  %3 = load ptr, ptr %2, align 8, !dbg !340
  %4 = getelementptr inbounds i8, ptr %3, i64 0, !dbg !340
  ret ptr %4, !dbg !340
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_load() #0 !dbg !341 {
  call void @ck_pr_fence_strict_load(), !dbg !342
  ret void, !dbg !342
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ck_pr_fas_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !343 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !347, !DIExpression(), !348)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !349, !DIExpression(), !348)
    #dbg_declare(ptr %5, !350, !DIExpression(), !348)
    #dbg_declare(ptr %6, !351, !DIExpression(), !348)
  %7 = load ptr, ptr %3, align 8, !dbg !348
  %8 = load i32, ptr %4, align 4, !dbg !348
  %9 = call { i32, i32 } asm sideeffect "1:ldxr ${0:w}, [$2]\0Astxr ${1:w}, ${3:w}, [$2]\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,r,~{memory},~{cc}"(ptr %7, i32 %8) #5, !dbg !348, !srcloc !352
  %10 = extractvalue { i32, i32 } %9, 0, !dbg !348
  %11 = extractvalue { i32, i32 } %9, 1, !dbg !348
  store i32 %10, ptr %5, align 4, !dbg !348
  store i32 %11, ptr %6, align 4, !dbg !348
  %12 = load i32, ptr %5, align 4, !dbg !348
  ret i32 %12, !dbg !348
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_dec_uint(ptr noundef %0) #0 !dbg !353 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !356, !DIExpression(), !357)
    #dbg_declare(ptr %3, !358, !DIExpression(), !357)
  store i32 0, ptr %3, align 4, !dbg !357
    #dbg_declare(ptr %4, !359, !DIExpression(), !357)
  store i32 0, ptr %4, align 4, !dbg !357
  %5 = load ptr, ptr %2, align 8, !dbg !357
  %6 = call { i32, i32 } asm sideeffect "1:ldxr ${0:w}, [$2]\0Asub ${0:w}, ${0:w}, #1\0Astxr ${1:w}, ${0:w}, [$2]\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,~{memory},~{cc}"(ptr %5) #5, !dbg !357, !srcloc !360
  %7 = extractvalue { i32, i32 } %6, 0, !dbg !357
  %8 = extractvalue { i32, i32 } %6, 1, !dbg !357
  store i32 %7, ptr %3, align 4, !dbg !357
  store i32 %8, ptr %4, align 4, !dbg !357
  ret void, !dbg !357
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_ptr(ptr noundef %0, ptr noundef %1) #0 !dbg !361 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !364, !DIExpression(), !365)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !366, !DIExpression(), !365)
  %5 = load ptr, ptr %3, align 8, !dbg !365
  %6 = load ptr, ptr %3, align 8, !dbg !365
  %7 = load ptr, ptr %4, align 8, !dbg !365
  call void asm sideeffect "str $2, [$1]", "=*m,r,r,~{memory}"(ptr elementtype(ptr) %5, ptr %6, ptr %7) #5, !dbg !365, !srcloc !367
  ret void, !dbg !365
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @ck_epoch_register(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !368 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !371, !DIExpression(), !372)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !373, !DIExpression(), !374)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !375, !DIExpression(), !376)
    #dbg_declare(ptr %7, !377, !DIExpression(), !381)
  %8 = load ptr, ptr %4, align 8, !dbg !382
  %9 = load ptr, ptr %5, align 8, !dbg !383
  %10 = getelementptr inbounds %struct.ck_epoch_record, ptr %9, i32 0, i32 1, !dbg !384
  store ptr %8, ptr %10, align 8, !dbg !385
  %11 = load ptr, ptr %5, align 8, !dbg !386
  %12 = getelementptr inbounds %struct.ck_epoch_record, ptr %11, i32 0, i32 2, !dbg !387
  store i32 0, ptr %12, align 16, !dbg !388
  %13 = load ptr, ptr %5, align 8, !dbg !389
  %14 = getelementptr inbounds %struct.ck_epoch_record, ptr %13, i32 0, i32 4, !dbg !390
  store i32 0, ptr %14, align 8, !dbg !391
  %15 = load ptr, ptr %5, align 8, !dbg !392
  %16 = getelementptr inbounds %struct.ck_epoch_record, ptr %15, i32 0, i32 3, !dbg !393
  store i32 0, ptr %16, align 4, !dbg !394
  %17 = load ptr, ptr %5, align 8, !dbg !395
  %18 = getelementptr inbounds %struct.ck_epoch_record, ptr %17, i32 0, i32 9, !dbg !396
  store i32 0, ptr %18, align 8, !dbg !397
  %19 = load ptr, ptr %5, align 8, !dbg !398
  %20 = getelementptr inbounds %struct.ck_epoch_record, ptr %19, i32 0, i32 8, !dbg !399
  store i32 0, ptr %20, align 4, !dbg !400
  %21 = load ptr, ptr %5, align 8, !dbg !401
  %22 = getelementptr inbounds %struct.ck_epoch_record, ptr %21, i32 0, i32 7, !dbg !402
  store i32 0, ptr %22, align 16, !dbg !403
  %23 = load ptr, ptr %6, align 8, !dbg !404
  %24 = load ptr, ptr %5, align 8, !dbg !405
  %25 = getelementptr inbounds %struct.ck_epoch_record, ptr %24, i32 0, i32 10, !dbg !406
  store ptr %23, ptr %25, align 32, !dbg !407
  %26 = load ptr, ptr %5, align 8, !dbg !408
  %27 = getelementptr inbounds %struct.ck_epoch_record, ptr %26, i32 0, i32 6, !dbg !409
  call void @llvm.memset.p0.i64(ptr align 64 %27, i8 0, i64 16, i1 false), !dbg !410
  store i64 0, ptr %7, align 8, !dbg !411
  br label %28, !dbg !413

28:                                               ; preds = %36, %3
  %29 = load i64, ptr %7, align 8, !dbg !414
  %30 = icmp ult i64 %29, 4, !dbg !416
  br i1 %30, label %31, label %39, !dbg !417

31:                                               ; preds = %28
  %32 = load ptr, ptr %5, align 8, !dbg !418
  %33 = getelementptr inbounds %struct.ck_epoch_record, ptr %32, i32 0, i32 11, !dbg !419
  %34 = load i64, ptr %7, align 8, !dbg !420
  %35 = getelementptr inbounds [4 x %struct.ck_stack], ptr %33, i64 0, i64 %34, !dbg !418
  call void @ck_stack_init(ptr noundef %35), !dbg !421
  br label %36, !dbg !421

36:                                               ; preds = %31
  %37 = load i64, ptr %7, align 8, !dbg !422
  %38 = add i64 %37, 1, !dbg !422
  store i64 %38, ptr %7, align 8, !dbg !422
  br label %28, !dbg !423, !llvm.loop !424

39:                                               ; preds = %28
  call void @ck_pr_fence_store(), !dbg !426
  %40 = load ptr, ptr %4, align 8, !dbg !427
  %41 = getelementptr inbounds %struct.ck_epoch, ptr %40, i32 0, i32 2, !dbg !428
  %42 = load ptr, ptr %5, align 8, !dbg !429
  %43 = getelementptr inbounds %struct.ck_epoch_record, ptr %42, i32 0, i32 0, !dbg !430
  call void @ck_stack_push_upmc(ptr noundef %41, ptr noundef %43), !dbg !431
  ret void, !dbg !432
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_stack_push_upmc(ptr noundef %0, ptr noundef %1) #0 !dbg !433 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !436, !DIExpression(), !437)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !438, !DIExpression(), !439)
    #dbg_declare(ptr %5, !440, !DIExpression(), !441)
  %6 = load ptr, ptr %3, align 8, !dbg !442
  %7 = getelementptr inbounds %struct.ck_stack, ptr %6, i32 0, i32 0, !dbg !442
  %8 = call ptr @ck_pr_md_load_ptr(ptr noundef %7), !dbg !442
  store ptr %8, ptr %5, align 8, !dbg !443
  %9 = load ptr, ptr %5, align 8, !dbg !444
  %10 = load ptr, ptr %4, align 8, !dbg !445
  %11 = getelementptr inbounds %struct.ck_stack_entry, ptr %10, i32 0, i32 0, !dbg !446
  store ptr %9, ptr %11, align 8, !dbg !447
  call void @ck_pr_fence_store(), !dbg !448
  br label %12, !dbg !449

12:                                               ; preds = %20, %2
  %13 = load ptr, ptr %3, align 8, !dbg !450
  %14 = getelementptr inbounds %struct.ck_stack, ptr %13, i32 0, i32 0, !dbg !451
  %15 = load ptr, ptr %5, align 8, !dbg !452
  %16 = load ptr, ptr %4, align 8, !dbg !453
  %17 = call i1 @ck_pr_cas_ptr_value(ptr noundef %14, ptr noundef %15, ptr noundef %16, ptr noundef %5), !dbg !454
  %18 = zext i1 %17 to i32, !dbg !454
  %19 = icmp eq i32 %18, 0, !dbg !455
  br i1 %19, label %20, label %24, !dbg !449

20:                                               ; preds = %12
  %21 = load ptr, ptr %5, align 8, !dbg !456
  %22 = load ptr, ptr %4, align 8, !dbg !458
  %23 = getelementptr inbounds %struct.ck_stack_entry, ptr %22, i32 0, i32 0, !dbg !459
  store ptr %21, ptr %23, align 8, !dbg !460
  call void @ck_pr_fence_store(), !dbg !461
  br label %12, !dbg !449, !llvm.loop !462

24:                                               ; preds = %12
  ret void, !dbg !464
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @ck_epoch_unregister(ptr noundef %0) #0 !dbg !465 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !468, !DIExpression(), !469)
    #dbg_declare(ptr %3, !470, !DIExpression(), !471)
  %5 = load ptr, ptr %2, align 8, !dbg !472
  %6 = getelementptr inbounds %struct.ck_epoch_record, ptr %5, i32 0, i32 1, !dbg !473
  %7 = load ptr, ptr %6, align 8, !dbg !473
  store ptr %7, ptr %3, align 8, !dbg !471
    #dbg_declare(ptr %4, !474, !DIExpression(), !475)
  %8 = load ptr, ptr %2, align 8, !dbg !476
  %9 = getelementptr inbounds %struct.ck_epoch_record, ptr %8, i32 0, i32 4, !dbg !477
  store i32 0, ptr %9, align 8, !dbg !478
  %10 = load ptr, ptr %2, align 8, !dbg !479
  %11 = getelementptr inbounds %struct.ck_epoch_record, ptr %10, i32 0, i32 3, !dbg !480
  store i32 0, ptr %11, align 4, !dbg !481
  %12 = load ptr, ptr %2, align 8, !dbg !482
  %13 = getelementptr inbounds %struct.ck_epoch_record, ptr %12, i32 0, i32 9, !dbg !483
  store i32 0, ptr %13, align 8, !dbg !484
  %14 = load ptr, ptr %2, align 8, !dbg !485
  %15 = getelementptr inbounds %struct.ck_epoch_record, ptr %14, i32 0, i32 8, !dbg !486
  store i32 0, ptr %15, align 4, !dbg !487
  %16 = load ptr, ptr %2, align 8, !dbg !488
  %17 = getelementptr inbounds %struct.ck_epoch_record, ptr %16, i32 0, i32 7, !dbg !489
  store i32 0, ptr %17, align 16, !dbg !490
  %18 = load ptr, ptr %2, align 8, !dbg !491
  %19 = getelementptr inbounds %struct.ck_epoch_record, ptr %18, i32 0, i32 6, !dbg !492
  call void @llvm.memset.p0.i64(ptr align 64 %19, i8 0, i64 16, i1 false), !dbg !493
  store i64 0, ptr %4, align 8, !dbg !494
  br label %20, !dbg !496

20:                                               ; preds = %28, %1
  %21 = load i64, ptr %4, align 8, !dbg !497
  %22 = icmp ult i64 %21, 4, !dbg !499
  br i1 %22, label %23, label %31, !dbg !500

23:                                               ; preds = %20
  %24 = load ptr, ptr %2, align 8, !dbg !501
  %25 = getelementptr inbounds %struct.ck_epoch_record, ptr %24, i32 0, i32 11, !dbg !502
  %26 = load i64, ptr %4, align 8, !dbg !503
  %27 = getelementptr inbounds [4 x %struct.ck_stack], ptr %25, i64 0, i64 %26, !dbg !501
  call void @ck_stack_init(ptr noundef %27), !dbg !504
  br label %28, !dbg !504

28:                                               ; preds = %23
  %29 = load i64, ptr %4, align 8, !dbg !505
  %30 = add i64 %29, 1, !dbg !505
  store i64 %30, ptr %4, align 8, !dbg !505
  br label %20, !dbg !506, !llvm.loop !507

31:                                               ; preds = %20
  %32 = load ptr, ptr %2, align 8, !dbg !509
  %33 = getelementptr inbounds %struct.ck_epoch_record, ptr %32, i32 0, i32 10, !dbg !509
  call void @ck_pr_md_store_ptr(ptr noundef %33, ptr noundef null), !dbg !509
  call void @ck_pr_fence_store(), !dbg !510
  %34 = load ptr, ptr %2, align 8, !dbg !511
  %35 = getelementptr inbounds %struct.ck_epoch_record, ptr %34, i32 0, i32 2, !dbg !511
  call void @ck_pr_md_store_uint(ptr noundef %35, i32 noundef 1), !dbg !511
  %36 = load ptr, ptr %3, align 8, !dbg !512
  %37 = getelementptr inbounds %struct.ck_epoch, ptr %36, i32 0, i32 1, !dbg !513
  call void @ck_pr_inc_uint(ptr noundef %37), !dbg !514
  ret void, !dbg !515
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_inc_uint(ptr noundef %0) #0 !dbg !516 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !517, !DIExpression(), !518)
    #dbg_declare(ptr %3, !519, !DIExpression(), !518)
  store i32 0, ptr %3, align 4, !dbg !518
    #dbg_declare(ptr %4, !520, !DIExpression(), !518)
  store i32 0, ptr %4, align 4, !dbg !518
  %5 = load ptr, ptr %2, align 8, !dbg !518
  %6 = call { i32, i32 } asm sideeffect "1:ldxr ${0:w}, [$2]\0Aadd ${0:w}, ${0:w}, #1\0Astxr ${1:w}, ${0:w}, [$2]\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,~{memory},~{cc}"(ptr %5) #5, !dbg !518, !srcloc !521
  %7 = extractvalue { i32, i32 } %6, 0, !dbg !518
  %8 = extractvalue { i32, i32 } %6, 1, !dbg !518
  store i32 %7, ptr %3, align 4, !dbg !518
  store i32 %8, ptr %4, align 4, !dbg !518
  ret void, !dbg !518
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @ck_epoch_reclaim(ptr noundef %0) #0 !dbg !522 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !523, !DIExpression(), !524)
    #dbg_declare(ptr %3, !525, !DIExpression(), !526)
  store i32 0, ptr %3, align 4, !dbg !527
  br label %4, !dbg !529

4:                                                ; preds = %11, %1
  %5 = load i32, ptr %3, align 4, !dbg !530
  %6 = icmp ult i32 %5, 4, !dbg !532
  br i1 %6, label %7, label %14, !dbg !533

7:                                                ; preds = %4
  %8 = load ptr, ptr %2, align 8, !dbg !534
  %9 = load i32, ptr %3, align 4, !dbg !535
  %10 = call i32 @ck_epoch_dispatch(ptr noundef %8, i32 noundef %9, ptr noundef null), !dbg !536
  br label %11, !dbg !536

11:                                               ; preds = %7
  %12 = load i32, ptr %3, align 4, !dbg !537
  %13 = add i32 %12, 1, !dbg !537
  store i32 %13, ptr %3, align 4, !dbg !537
  br label %4, !dbg !538, !llvm.loop !539

14:                                               ; preds = %4
  ret void, !dbg !541
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ck_epoch_dispatch(ptr noundef %0, i32 noundef %1, ptr noundef %2) #0 !dbg !542 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !546, !DIExpression(), !547)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !548, !DIExpression(), !549)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !550, !DIExpression(), !551)
    #dbg_declare(ptr %7, !552, !DIExpression(), !553)
  %15 = load i32, ptr %5, align 4, !dbg !554
  %16 = and i32 %15, 3, !dbg !555
  store i32 %16, ptr %7, align 4, !dbg !553
    #dbg_declare(ptr %8, !556, !DIExpression(), !557)
    #dbg_declare(ptr %9, !558, !DIExpression(), !559)
    #dbg_declare(ptr %10, !560, !DIExpression(), !561)
    #dbg_declare(ptr %11, !562, !DIExpression(), !563)
    #dbg_declare(ptr %12, !564, !DIExpression(), !565)
    #dbg_declare(ptr %13, !566, !DIExpression(), !567)
  store i32 0, ptr %13, align 4, !dbg !567
  %17 = load ptr, ptr %4, align 8, !dbg !568
  %18 = getelementptr inbounds %struct.ck_epoch_record, ptr %17, i32 0, i32 11, !dbg !569
  %19 = load i32, ptr %7, align 4, !dbg !570
  %20 = zext i32 %19 to i64, !dbg !568
  %21 = getelementptr inbounds [4 x %struct.ck_stack], ptr %18, i64 0, i64 %20, !dbg !568
  %22 = call ptr @ck_stack_batch_pop_upmc(ptr noundef %21), !dbg !571
  store ptr %22, ptr %8, align 8, !dbg !572
  %23 = load ptr, ptr %8, align 8, !dbg !573
  store ptr %23, ptr %10, align 8, !dbg !575
  br label %24, !dbg !576

24:                                               ; preds = %47, %3
  %25 = load ptr, ptr %10, align 8, !dbg !577
  %26 = icmp ne ptr %25, null, !dbg !579
  br i1 %26, label %27, label %49, !dbg !580

27:                                               ; preds = %24
    #dbg_declare(ptr %14, !581, !DIExpression(), !583)
  %28 = load ptr, ptr %10, align 8, !dbg !584
  %29 = call ptr @ck_epoch_entry_container(ptr noundef %28), !dbg !585
  store ptr %29, ptr %14, align 8, !dbg !583
  %30 = load ptr, ptr %10, align 8, !dbg !586
  %31 = getelementptr inbounds %struct.ck_stack_entry, ptr %30, i32 0, i32 0, !dbg !586
  %32 = load ptr, ptr %31, align 8, !dbg !586
  store ptr %32, ptr %9, align 8, !dbg !587
  %33 = load ptr, ptr %6, align 8, !dbg !588
  %34 = icmp ne ptr %33, null, !dbg !590
  br i1 %34, label %35, label %39, !dbg !591

35:                                               ; preds = %27
  %36 = load ptr, ptr %6, align 8, !dbg !592
  %37 = load ptr, ptr %14, align 8, !dbg !593
  %38 = getelementptr inbounds %struct.ck_epoch_entry, ptr %37, i32 0, i32 1, !dbg !594
  call void @ck_stack_push_spnc(ptr noundef %36, ptr noundef %38), !dbg !595
  br label %44, !dbg !595

39:                                               ; preds = %27
  %40 = load ptr, ptr %14, align 8, !dbg !596
  %41 = getelementptr inbounds %struct.ck_epoch_entry, ptr %40, i32 0, i32 0, !dbg !597
  %42 = load ptr, ptr %41, align 8, !dbg !597
  %43 = load ptr, ptr %14, align 8, !dbg !598
  call void %42(ptr noundef %43), !dbg !596
  br label %44

44:                                               ; preds = %39, %35
  %45 = load i32, ptr %13, align 4, !dbg !599
  %46 = add i32 %45, 1, !dbg !599
  store i32 %46, ptr %13, align 4, !dbg !599
  br label %47, !dbg !600

47:                                               ; preds = %44
  %48 = load ptr, ptr %9, align 8, !dbg !601
  store ptr %48, ptr %10, align 8, !dbg !602
  br label %24, !dbg !603, !llvm.loop !604

49:                                               ; preds = %24
  %50 = load ptr, ptr %4, align 8, !dbg !606
  %51 = getelementptr inbounds %struct.ck_epoch_record, ptr %50, i32 0, i32 8, !dbg !606
  %52 = call i32 @ck_pr_md_load_uint(ptr noundef %51), !dbg !606
  store i32 %52, ptr %12, align 4, !dbg !607
  %53 = load ptr, ptr %4, align 8, !dbg !608
  %54 = getelementptr inbounds %struct.ck_epoch_record, ptr %53, i32 0, i32 7, !dbg !608
  %55 = call i32 @ck_pr_md_load_uint(ptr noundef %54), !dbg !608
  store i32 %55, ptr %11, align 4, !dbg !609
  %56 = load i32, ptr %11, align 4, !dbg !610
  %57 = load i32, ptr %12, align 4, !dbg !612
  %58 = icmp ugt i32 %56, %57, !dbg !613
  br i1 %58, label %59, label %63, !dbg !614

59:                                               ; preds = %49
  %60 = load ptr, ptr %4, align 8, !dbg !615
  %61 = getelementptr inbounds %struct.ck_epoch_record, ptr %60, i32 0, i32 8, !dbg !615
  %62 = load i32, ptr %12, align 4, !dbg !615
  call void @ck_pr_md_store_uint(ptr noundef %61, i32 noundef %62), !dbg !615
  br label %63, !dbg !615

63:                                               ; preds = %59, %49
  %64 = load i32, ptr %13, align 4, !dbg !616
  %65 = icmp ugt i32 %64, 0, !dbg !618
  br i1 %65, label %66, label %73, !dbg !619

66:                                               ; preds = %63
  %67 = load ptr, ptr %4, align 8, !dbg !620
  %68 = getelementptr inbounds %struct.ck_epoch_record, ptr %67, i32 0, i32 9, !dbg !622
  %69 = load i32, ptr %13, align 4, !dbg !623
  call void @ck_pr_add_uint(ptr noundef %68, i32 noundef %69), !dbg !624
  %70 = load ptr, ptr %4, align 8, !dbg !625
  %71 = getelementptr inbounds %struct.ck_epoch_record, ptr %70, i32 0, i32 7, !dbg !626
  %72 = load i32, ptr %13, align 4, !dbg !627
  call void @ck_pr_sub_uint(ptr noundef %71, i32 noundef %72), !dbg !628
  br label %73, !dbg !629

73:                                               ; preds = %66, %63
  %74 = load i32, ptr %13, align 4, !dbg !630
  ret i32 %74, !dbg !631
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @ck_epoch_synchronize_wait(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !632 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i8, align 1
  %21 = alloca i8, align 1
  %22 = alloca i32, align 4
  store ptr %0, ptr %12, align 8
    #dbg_declare(ptr %12, !640, !DIExpression(), !641)
  store ptr %1, ptr %13, align 8
    #dbg_declare(ptr %13, !642, !DIExpression(), !643)
  store ptr %2, ptr %14, align 8
    #dbg_declare(ptr %14, !644, !DIExpression(), !645)
    #dbg_declare(ptr %15, !646, !DIExpression(), !647)
    #dbg_declare(ptr %16, !648, !DIExpression(), !649)
    #dbg_declare(ptr %17, !650, !DIExpression(), !651)
    #dbg_declare(ptr %18, !652, !DIExpression(), !653)
    #dbg_declare(ptr %19, !654, !DIExpression(), !655)
    #dbg_declare(ptr %20, !656, !DIExpression(), !657)
  call void @ck_pr_fence_memory(), !dbg !658
  %23 = load ptr, ptr %12, align 8, !dbg !659
  %24 = getelementptr inbounds %struct.ck_epoch, ptr %23, i32 0, i32 0, !dbg !659
  %25 = call i32 @ck_pr_md_load_uint(ptr noundef %24), !dbg !659
  store i32 %25, ptr %17, align 4, !dbg !660
  store i32 %25, ptr %16, align 4, !dbg !661
  %26 = load i32, ptr %17, align 4, !dbg !662
  %27 = add i32 %26, 3, !dbg !663
  store i32 %27, ptr %18, align 4, !dbg !664
  store i32 0, ptr %19, align 4, !dbg !665
  store ptr null, ptr %15, align 8, !dbg !667
  br label %28, !dbg !668

28:                                               ; preds = %104, %3
  %29 = load i32, ptr %19, align 4, !dbg !669
  %30 = icmp ult i32 %29, 2, !dbg !671
  br i1 %30, label %31, label %107, !dbg !672

31:                                               ; preds = %28
    #dbg_declare(ptr %21, !673, !DIExpression(), !675)
  br label %32, !dbg !676

32:                                               ; preds = %84, %58, %31
  %33 = load ptr, ptr %12, align 8, !dbg !677
  %34 = load ptr, ptr %15, align 8, !dbg !678
  %35 = load i32, ptr %16, align 4, !dbg !679
  %36 = call ptr @ck_epoch_scan(ptr noundef %33, ptr noundef %34, i32 noundef %35, ptr noundef %20), !dbg !680
  store ptr %36, ptr %15, align 8, !dbg !681
  %37 = load ptr, ptr %15, align 8, !dbg !682
  %38 = icmp ne ptr %37, null, !dbg !683
  br i1 %38, label %39, label %85, !dbg !676

39:                                               ; preds = %32
    #dbg_declare(ptr %22, !684, !DIExpression(), !686)
  call void @ck_pr_stall(), !dbg !687
  %40 = load ptr, ptr %12, align 8, !dbg !688
  %41 = getelementptr inbounds %struct.ck_epoch, ptr %40, i32 0, i32 0, !dbg !688
  %42 = call i32 @ck_pr_md_load_uint(ptr noundef %41), !dbg !688
  store i32 %42, ptr %22, align 4, !dbg !689
  %43 = load i32, ptr %22, align 4, !dbg !690
  %44 = load i32, ptr %16, align 4, !dbg !692
  %45 = icmp eq i32 %43, %44, !dbg !693
  br i1 %45, label %46, label %59, !dbg !694

46:                                               ; preds = %39
  %47 = load ptr, ptr %12, align 8, !dbg !695
  %48 = load ptr, ptr %15, align 8, !dbg !697
  %49 = load ptr, ptr %13, align 8, !dbg !698
  %50 = load ptr, ptr %14, align 8, !dbg !699
  store ptr %47, ptr %4, align 8
    #dbg_declare(ptr %4, !700, !DIExpression(), !704)
  store ptr %48, ptr %5, align 8
    #dbg_declare(ptr %5, !706, !DIExpression(), !707)
  store ptr %49, ptr %6, align 8
    #dbg_declare(ptr %6, !708, !DIExpression(), !709)
  store ptr %50, ptr %7, align 8
    #dbg_declare(ptr %7, !710, !DIExpression(), !711)
  %51 = load ptr, ptr %6, align 8, !dbg !712
  %52 = icmp ne ptr %51, null, !dbg !714
  br i1 %52, label %53, label %58, !dbg !715

53:                                               ; preds = %46
  %54 = load ptr, ptr %6, align 8, !dbg !716
  %55 = load ptr, ptr %4, align 8, !dbg !717
  %56 = load ptr, ptr %5, align 8, !dbg !718
  %57 = load ptr, ptr %7, align 8, !dbg !719
  call void %54(ptr noundef %55, ptr noundef %56, ptr noundef %57) #5, !dbg !716
  br label %58, !dbg !716

58:                                               ; preds = %46, %53
  br label %32, !dbg !720, !llvm.loop !721

59:                                               ; preds = %39
  %60 = load i32, ptr %22, align 4, !dbg !723
  store i32 %60, ptr %16, align 4, !dbg !724
  %61 = load i32, ptr %18, align 4, !dbg !725
  %62 = load i32, ptr %17, align 4, !dbg !727
  %63 = icmp ugt i32 %61, %62, !dbg !728
  %64 = zext i1 %63 to i32, !dbg !728
  %65 = load i32, ptr %16, align 4, !dbg !729
  %66 = load i32, ptr %18, align 4, !dbg !730
  %67 = icmp uge i32 %65, %66, !dbg !731
  %68 = zext i1 %67 to i32, !dbg !731
  %69 = and i32 %64, %68, !dbg !732
  %70 = icmp ne i32 %69, 0, !dbg !732
  br i1 %70, label %71, label %72, !dbg !733

71:                                               ; preds = %59
  br label %108, !dbg !734

72:                                               ; preds = %59
  %73 = load ptr, ptr %12, align 8, !dbg !735
  %74 = load ptr, ptr %15, align 8, !dbg !736
  %75 = load ptr, ptr %13, align 8, !dbg !737
  %76 = load ptr, ptr %14, align 8, !dbg !738
  store ptr %73, ptr %8, align 8
    #dbg_declare(ptr %8, !700, !DIExpression(), !739)
  store ptr %74, ptr %9, align 8
    #dbg_declare(ptr %9, !706, !DIExpression(), !741)
  store ptr %75, ptr %10, align 8
    #dbg_declare(ptr %10, !708, !DIExpression(), !742)
  store ptr %76, ptr %11, align 8
    #dbg_declare(ptr %11, !710, !DIExpression(), !743)
  %77 = load ptr, ptr %10, align 8, !dbg !744
  %78 = icmp ne ptr %77, null, !dbg !745
  br i1 %78, label %79, label %84, !dbg !746

79:                                               ; preds = %72
  %80 = load ptr, ptr %10, align 8, !dbg !747
  %81 = load ptr, ptr %8, align 8, !dbg !748
  %82 = load ptr, ptr %9, align 8, !dbg !749
  %83 = load ptr, ptr %11, align 8, !dbg !750
  call void %80(ptr noundef %81, ptr noundef %82, ptr noundef %83) #5, !dbg !747
  br label %84, !dbg !747

84:                                               ; preds = %72, %79
  store ptr null, ptr %15, align 8, !dbg !751
  br label %32, !dbg !676, !llvm.loop !721

85:                                               ; preds = %32
  %86 = load i8, ptr %20, align 1, !dbg !752
  %87 = trunc i8 %86 to i1, !dbg !752
  %88 = zext i1 %87 to i32, !dbg !752
  %89 = icmp eq i32 %88, 0, !dbg !754
  br i1 %89, label %90, label %91, !dbg !755

90:                                               ; preds = %85
  br label %107, !dbg !756

91:                                               ; preds = %85
  %92 = load ptr, ptr %12, align 8, !dbg !757
  %93 = getelementptr inbounds %struct.ck_epoch, ptr %92, i32 0, i32 0, !dbg !758
  %94 = load i32, ptr %16, align 4, !dbg !759
  %95 = load i32, ptr %16, align 4, !dbg !760
  %96 = add i32 %95, 1, !dbg !761
  %97 = call i1 @ck_pr_cas_uint_value(ptr noundef %93, i32 noundef %94, i32 noundef %96, ptr noundef %16), !dbg !762
  %98 = zext i1 %97 to i8, !dbg !763
  store i8 %98, ptr %21, align 1, !dbg !763
  call void @ck_pr_fence_atomic_load(), !dbg !764
  %99 = load i32, ptr %16, align 4, !dbg !765
  %100 = load i8, ptr %21, align 1, !dbg !766
  %101 = trunc i8 %100 to i1, !dbg !766
  %102 = zext i1 %101 to i32, !dbg !766
  %103 = add i32 %99, %102, !dbg !767
  store i32 %103, ptr %16, align 4, !dbg !768
  br label %104, !dbg !769

104:                                              ; preds = %91
  store ptr null, ptr %15, align 8, !dbg !770
  %105 = load i32, ptr %19, align 4, !dbg !771
  %106 = add i32 %105, 1, !dbg !771
  store i32 %106, ptr %19, align 4, !dbg !771
  br label %28, !dbg !772, !llvm.loop !773

107:                                              ; preds = %90, %28
  br label %108, !dbg !774

108:                                              ; preds = %107, %71
    #dbg_label(!775, !776)
  call void @ck_pr_fence_memory(), !dbg !777
  ret void, !dbg !778
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_memory() #0 !dbg !779 {
  call void @ck_pr_fence_strict_memory(), !dbg !780
  ret void, !dbg !780
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_epoch_scan(ptr noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %3) #0 !dbg !781 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
    #dbg_declare(ptr %6, !785, !DIExpression(), !786)
  store ptr %1, ptr %7, align 8
    #dbg_declare(ptr %7, !787, !DIExpression(), !788)
  store i32 %2, ptr %8, align 4
    #dbg_declare(ptr %8, !789, !DIExpression(), !790)
  store ptr %3, ptr %9, align 8
    #dbg_declare(ptr %9, !791, !DIExpression(), !792)
    #dbg_declare(ptr %10, !793, !DIExpression(), !794)
  %13 = load ptr, ptr %7, align 8, !dbg !795
  %14 = icmp eq ptr %13, null, !dbg !797
  br i1 %14, label %15, label %21, !dbg !798

15:                                               ; preds = %4
  %16 = load ptr, ptr %6, align 8, !dbg !799
  %17 = getelementptr inbounds %struct.ck_epoch, ptr %16, i32 0, i32 2, !dbg !799
  %18 = getelementptr inbounds %struct.ck_stack, ptr %17, i32 0, i32 0, !dbg !799
  %19 = load ptr, ptr %18, align 8, !dbg !799
  store ptr %19, ptr %10, align 8, !dbg !801
  %20 = load ptr, ptr %9, align 8, !dbg !802
  store i8 0, ptr %20, align 1, !dbg !803
  br label %25, !dbg !804

21:                                               ; preds = %4
  %22 = load ptr, ptr %7, align 8, !dbg !805
  %23 = getelementptr inbounds %struct.ck_epoch_record, ptr %22, i32 0, i32 0, !dbg !807
  store ptr %23, ptr %10, align 8, !dbg !808
  %24 = load ptr, ptr %9, align 8, !dbg !809
  store i8 1, ptr %24, align 1, !dbg !810
  br label %25

25:                                               ; preds = %21, %15
  br label %26, !dbg !811

26:                                               ; preds = %64, %38, %25
  %27 = load ptr, ptr %10, align 8, !dbg !812
  %28 = icmp ne ptr %27, null, !dbg !813
  br i1 %28, label %29, label %68, !dbg !811

29:                                               ; preds = %26
    #dbg_declare(ptr %11, !814, !DIExpression(), !816)
    #dbg_declare(ptr %12, !817, !DIExpression(), !818)
  %30 = load ptr, ptr %10, align 8, !dbg !819
  %31 = call ptr @ck_epoch_record_container(ptr noundef %30), !dbg !820
  store ptr %31, ptr %7, align 8, !dbg !821
  %32 = load ptr, ptr %7, align 8, !dbg !822
  %33 = getelementptr inbounds %struct.ck_epoch_record, ptr %32, i32 0, i32 2, !dbg !822
  %34 = call i32 @ck_pr_md_load_uint(ptr noundef %33), !dbg !822
  store i32 %34, ptr %11, align 4, !dbg !823
  %35 = load i32, ptr %11, align 4, !dbg !824
  %36 = and i32 %35, 1, !dbg !826
  %37 = icmp ne i32 %36, 0, !dbg !826
  br i1 %37, label %38, label %42, !dbg !827

38:                                               ; preds = %29
  %39 = load ptr, ptr %10, align 8, !dbg !828
  %40 = getelementptr inbounds %struct.ck_stack_entry, ptr %39, i32 0, i32 0, !dbg !828
  %41 = load ptr, ptr %40, align 8, !dbg !828
  store ptr %41, ptr %10, align 8, !dbg !830
  br label %26, !dbg !831, !llvm.loop !832

42:                                               ; preds = %29
  %43 = load ptr, ptr %7, align 8, !dbg !834
  %44 = getelementptr inbounds %struct.ck_epoch_record, ptr %43, i32 0, i32 4, !dbg !834
  %45 = call i32 @ck_pr_md_load_uint(ptr noundef %44), !dbg !834
  store i32 %45, ptr %12, align 4, !dbg !835
  %46 = load i32, ptr %12, align 4, !dbg !836
  %47 = load ptr, ptr %9, align 8, !dbg !837
  %48 = load i8, ptr %47, align 1, !dbg !838
  %49 = trunc i8 %48 to i1, !dbg !838
  %50 = zext i1 %49 to i32, !dbg !838
  %51 = or i32 %50, %46, !dbg !838
  %52 = icmp ne i32 %51, 0, !dbg !838
  %53 = zext i1 %52 to i8, !dbg !838
  store i8 %53, ptr %47, align 1, !dbg !838
  %54 = load i32, ptr %12, align 4, !dbg !839
  %55 = icmp ne i32 %54, 0, !dbg !841
  br i1 %55, label %56, label %64, !dbg !842

56:                                               ; preds = %42
  %57 = load ptr, ptr %7, align 8, !dbg !843
  %58 = getelementptr inbounds %struct.ck_epoch_record, ptr %57, i32 0, i32 3, !dbg !843
  %59 = call i32 @ck_pr_md_load_uint(ptr noundef %58), !dbg !843
  %60 = load i32, ptr %8, align 4, !dbg !844
  %61 = icmp ne i32 %59, %60, !dbg !845
  br i1 %61, label %62, label %64, !dbg !846

62:                                               ; preds = %56
  %63 = load ptr, ptr %7, align 8, !dbg !847
  store ptr %63, ptr %5, align 8, !dbg !848
  br label %69, !dbg !848

64:                                               ; preds = %56, %42
  %65 = load ptr, ptr %10, align 8, !dbg !849
  %66 = getelementptr inbounds %struct.ck_stack_entry, ptr %65, i32 0, i32 0, !dbg !849
  %67 = load ptr, ptr %66, align 8, !dbg !849
  store ptr %67, ptr %10, align 8, !dbg !850
  br label %26, !dbg !811, !llvm.loop !832

68:                                               ; preds = %26
  store ptr null, ptr %5, align 8, !dbg !851
  br label %69, !dbg !851

69:                                               ; preds = %68, %62
  %70 = load ptr, ptr %5, align 8, !dbg !852
  ret ptr %70, !dbg !852
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_stall() #0 !dbg !853 {
  call void asm sideeffect "", "~{memory}"() #5, !dbg !854, !srcloc !855
  ret void, !dbg !856
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @ck_pr_cas_uint_value(ptr noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef %3) #0 !dbg !857 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
    #dbg_declare(ptr %5, !860, !DIExpression(), !861)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !862, !DIExpression(), !861)
  store i32 %2, ptr %7, align 4
    #dbg_declare(ptr %7, !863, !DIExpression(), !861)
  store ptr %3, ptr %8, align 8
    #dbg_declare(ptr %8, !864, !DIExpression(), !861)
    #dbg_declare(ptr %9, !865, !DIExpression(), !861)
    #dbg_declare(ptr %10, !866, !DIExpression(), !861)
  %11 = load ptr, ptr %5, align 8, !dbg !861
  %12 = load i32, ptr %7, align 4, !dbg !861
  %13 = load i32, ptr %6, align 4, !dbg !861
  %14 = call { i32, i32 } asm sideeffect "1:\0Aldxr ${0:w}, [$2]\0Acmp  ${0:w}, ${4:w}\0Ab.ne 2f\0Astxr ${1:w}, ${3:w}, [$2]\0Acbnz ${1:w}, 1b\0A2:", "=&r,=&r,r,r,r,~{memory},~{cc}"(ptr %11, i32 %12, i32 %13) #5, !dbg !861, !srcloc !867
  %15 = extractvalue { i32, i32 } %14, 0, !dbg !861
  %16 = extractvalue { i32, i32 } %14, 1, !dbg !861
  store i32 %15, ptr %9, align 4, !dbg !861
  store i32 %16, ptr %10, align 4, !dbg !861
  %17 = load i32, ptr %9, align 4, !dbg !861
  %18 = load ptr, ptr %8, align 8, !dbg !861
  store i32 %17, ptr %18, align 4, !dbg !861
  %19 = load i32, ptr %9, align 4, !dbg !861
  %20 = load i32, ptr %6, align 4, !dbg !861
  %21 = icmp eq i32 %19, %20, !dbg !861
  ret i1 %21, !dbg !861
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_atomic_load() #0 !dbg !868 {
  call void @ck_pr_fence_strict_atomic_load(), !dbg !869
  ret void, !dbg !869
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @ck_epoch_synchronize(ptr noundef %0) #0 !dbg !870 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !871, !DIExpression(), !872)
  %3 = load ptr, ptr %2, align 8, !dbg !873
  %4 = getelementptr inbounds %struct.ck_epoch_record, ptr %3, i32 0, i32 1, !dbg !874
  %5 = load ptr, ptr %4, align 8, !dbg !874
  call void @ck_epoch_synchronize_wait(ptr noundef %5, ptr noundef null, ptr noundef null), !dbg !875
  ret void, !dbg !876
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @ck_epoch_barrier(ptr noundef %0) #0 !dbg !877 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !878, !DIExpression(), !879)
  %3 = load ptr, ptr %2, align 8, !dbg !880
  call void @ck_epoch_synchronize(ptr noundef %3), !dbg !881
  %4 = load ptr, ptr %2, align 8, !dbg !882
  call void @ck_epoch_reclaim(ptr noundef %4), !dbg !883
  ret void, !dbg !884
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @ck_epoch_barrier_wait(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !885 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !888, !DIExpression(), !889)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !890, !DIExpression(), !891)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !892, !DIExpression(), !893)
  %7 = load ptr, ptr %4, align 8, !dbg !894
  %8 = getelementptr inbounds %struct.ck_epoch_record, ptr %7, i32 0, i32 1, !dbg !895
  %9 = load ptr, ptr %8, align 8, !dbg !895
  %10 = load ptr, ptr %5, align 8, !dbg !896
  %11 = load ptr, ptr %6, align 8, !dbg !897
  call void @ck_epoch_synchronize_wait(ptr noundef %9, ptr noundef %10, ptr noundef %11), !dbg !898
  %12 = load ptr, ptr %4, align 8, !dbg !899
  call void @ck_epoch_reclaim(ptr noundef %12), !dbg !900
  ret void, !dbg !901
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i1 @ck_epoch_poll_deferred(ptr noundef %0, ptr noundef %1) #0 !dbg !902 {
  %3 = alloca i1, align 1
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i8, align 1
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !905, !DIExpression(), !906)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !907, !DIExpression(), !908)
    #dbg_declare(ptr %6, !909, !DIExpression(), !910)
    #dbg_declare(ptr %7, !911, !DIExpression(), !912)
    #dbg_declare(ptr %8, !913, !DIExpression(), !914)
  store ptr null, ptr %8, align 8, !dbg !914
    #dbg_declare(ptr %9, !915, !DIExpression(), !916)
  %11 = load ptr, ptr %4, align 8, !dbg !917
  %12 = getelementptr inbounds %struct.ck_epoch_record, ptr %11, i32 0, i32 1, !dbg !918
  %13 = load ptr, ptr %12, align 8, !dbg !918
  store ptr %13, ptr %9, align 8, !dbg !916
    #dbg_declare(ptr %10, !919, !DIExpression(), !920)
  %14 = load ptr, ptr %9, align 8, !dbg !921
  %15 = getelementptr inbounds %struct.ck_epoch, ptr %14, i32 0, i32 0, !dbg !921
  %16 = call i32 @ck_pr_md_load_uint(ptr noundef %15), !dbg !921
  store i32 %16, ptr %7, align 4, !dbg !922
  call void @ck_pr_fence_memory(), !dbg !923
  %17 = load ptr, ptr %4, align 8, !dbg !924
  %18 = load i32, ptr %7, align 4, !dbg !925
  %19 = sub i32 %18, 2, !dbg !926
  %20 = load ptr, ptr %5, align 8, !dbg !927
  %21 = call i32 @ck_epoch_dispatch(ptr noundef %17, i32 noundef %19, ptr noundef %20), !dbg !928
  store i32 %21, ptr %10, align 4, !dbg !929
  %22 = load ptr, ptr %9, align 8, !dbg !930
  %23 = load ptr, ptr %8, align 8, !dbg !931
  %24 = load i32, ptr %7, align 4, !dbg !932
  %25 = call ptr @ck_epoch_scan(ptr noundef %22, ptr noundef %23, i32 noundef %24, ptr noundef %6), !dbg !933
  store ptr %25, ptr %8, align 8, !dbg !934
  %26 = load ptr, ptr %8, align 8, !dbg !935
  %27 = icmp ne ptr %26, null, !dbg !937
  br i1 %27, label %28, label %31, !dbg !938

28:                                               ; preds = %2
  %29 = load i32, ptr %10, align 4, !dbg !939
  %30 = icmp ugt i32 %29, 0, !dbg !940
  store i1 %30, ptr %3, align 1, !dbg !941
  br label %64, !dbg !941

31:                                               ; preds = %2
  %32 = load i8, ptr %6, align 1, !dbg !942
  %33 = trunc i8 %32 to i1, !dbg !942
  %34 = zext i1 %33 to i32, !dbg !942
  %35 = icmp eq i32 %34, 0, !dbg !944
  br i1 %35, label %36, label %52, !dbg !945

36:                                               ; preds = %31
  %37 = load i32, ptr %7, align 4, !dbg !946
  %38 = load ptr, ptr %4, align 8, !dbg !948
  %39 = getelementptr inbounds %struct.ck_epoch_record, ptr %38, i32 0, i32 3, !dbg !949
  store i32 %37, ptr %39, align 4, !dbg !950
  store i32 0, ptr %7, align 4, !dbg !951
  br label %40, !dbg !953

40:                                               ; preds = %48, %36
  %41 = load i32, ptr %7, align 4, !dbg !954
  %42 = icmp ult i32 %41, 4, !dbg !956
  br i1 %42, label %43, label %51, !dbg !957

43:                                               ; preds = %40
  %44 = load ptr, ptr %4, align 8, !dbg !958
  %45 = load i32, ptr %7, align 4, !dbg !959
  %46 = load ptr, ptr %5, align 8, !dbg !960
  %47 = call i32 @ck_epoch_dispatch(ptr noundef %44, i32 noundef %45, ptr noundef %46), !dbg !961
  br label %48, !dbg !961

48:                                               ; preds = %43
  %49 = load i32, ptr %7, align 4, !dbg !962
  %50 = add i32 %49, 1, !dbg !962
  store i32 %50, ptr %7, align 4, !dbg !962
  br label %40, !dbg !963, !llvm.loop !964

51:                                               ; preds = %40
  store i1 true, ptr %3, align 1, !dbg !966
  br label %64, !dbg !966

52:                                               ; preds = %31
  %53 = load ptr, ptr %9, align 8, !dbg !967
  %54 = getelementptr inbounds %struct.ck_epoch, ptr %53, i32 0, i32 0, !dbg !968
  %55 = load i32, ptr %7, align 4, !dbg !969
  %56 = load i32, ptr %7, align 4, !dbg !970
  %57 = add i32 %56, 1, !dbg !971
  %58 = call i1 @ck_pr_cas_uint(ptr noundef %54, i32 noundef %55, i32 noundef %57), !dbg !972
  %59 = load ptr, ptr %4, align 8, !dbg !973
  %60 = load i32, ptr %7, align 4, !dbg !974
  %61 = sub i32 %60, 1, !dbg !975
  %62 = load ptr, ptr %5, align 8, !dbg !976
  %63 = call i32 @ck_epoch_dispatch(ptr noundef %59, i32 noundef %61, ptr noundef %62), !dbg !977
  store i1 true, ptr %3, align 1, !dbg !978
  br label %64, !dbg !978

64:                                               ; preds = %52, %51, %28
  %65 = load i1, ptr %3, align 1, !dbg !979
  ret i1 %65, !dbg !979
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @ck_pr_cas_uint(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !980 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !983, !DIExpression(), !984)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !985, !DIExpression(), !984)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !986, !DIExpression(), !984)
    #dbg_declare(ptr %7, !987, !DIExpression(), !984)
    #dbg_declare(ptr %8, !988, !DIExpression(), !984)
  %9 = load ptr, ptr %4, align 8, !dbg !984
  %10 = load i32, ptr %6, align 4, !dbg !984
  %11 = load i32, ptr %5, align 4, !dbg !984
  %12 = call { i32, i32 } asm sideeffect "1:ldxr ${0:w}, [$2]\0Acmp  ${0:w}, ${4:w}\0Ab.ne 2f\0Astxr ${1:w}, ${3:w}, [$2]\0Acbnz ${1:w}, 1b\0A2:", "=&r,=&r,r,r,r,~{memory},~{cc}"(ptr %9, i32 %10, i32 %11) #5, !dbg !984, !srcloc !989
  %13 = extractvalue { i32, i32 } %12, 0, !dbg !984
  %14 = extractvalue { i32, i32 } %12, 1, !dbg !984
  store i32 %13, ptr %7, align 4, !dbg !984
  store i32 %14, ptr %8, align 4, !dbg !984
  %15 = load i32, ptr %7, align 4, !dbg !984
  %16 = load i32, ptr %5, align 4, !dbg !984
  %17 = icmp eq i32 %15, %16, !dbg !984
  ret i1 %17, !dbg !984
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i1 @ck_epoch_poll(ptr noundef %0) #0 !dbg !990 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !993, !DIExpression(), !994)
  %3 = load ptr, ptr %2, align 8, !dbg !995
  %4 = call i1 @ck_epoch_poll_deferred(ptr noundef %3, ptr noundef null), !dbg !996
  ret i1 %4, !dbg !997
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main(i32 noundef %0, ptr noundef %1) #0 !dbg !998 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca [4 x i64], align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store i32 0, ptr %3, align 4
  store i32 %0, ptr %4, align 4
    #dbg_declare(ptr %4, !1002, !DIExpression(), !1003)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !1004, !DIExpression(), !1005)
    #dbg_declare(ptr %6, !1006, !DIExpression(), !1010)
  call void @ck_epoch_init(ptr noundef @stack_epoch), !dbg !1011
    #dbg_declare(ptr %7, !1012, !DIExpression(), !1014)
  store i32 0, ptr %7, align 4, !dbg !1014
  br label %9, !dbg !1015

9:                                                ; preds = %23, %2
  %10 = load i32, ptr %7, align 4, !dbg !1016
  %11 = icmp slt i32 %10, 4, !dbg !1018
  br i1 %11, label %12, label %26, !dbg !1019

12:                                               ; preds = %9
  %13 = load i32, ptr %7, align 4, !dbg !1020
  %14 = sext i32 %13 to i64, !dbg !1022
  %15 = getelementptr inbounds [4 x %struct.ck_epoch_record], ptr @records, i64 0, i64 %14, !dbg !1022
  call void @ck_epoch_register(ptr noundef @stack_epoch, ptr noundef %15, ptr noundef null), !dbg !1023
  %16 = load i32, ptr %7, align 4, !dbg !1024
  %17 = sext i32 %16 to i64, !dbg !1025
  %18 = getelementptr inbounds [4 x i64], ptr %6, i64 0, i64 %17, !dbg !1025
  %19 = load i32, ptr %7, align 4, !dbg !1026
  %20 = sext i32 %19 to i64, !dbg !1027
  %21 = getelementptr inbounds [4 x %struct.ck_epoch_record], ptr @records, i64 0, i64 %20, !dbg !1027
  %22 = call i32 @pthread_create(ptr noundef %18, ptr noundef null, ptr noundef @thread, ptr noundef %21) #5, !dbg !1028
  br label %23, !dbg !1029

23:                                               ; preds = %12
  %24 = load i32, ptr %7, align 4, !dbg !1030
  %25 = add nsw i32 %24, 1, !dbg !1030
  store i32 %25, ptr %7, align 4, !dbg !1030
  br label %9, !dbg !1031, !llvm.loop !1032

26:                                               ; preds = %9
    #dbg_declare(ptr %8, !1034, !DIExpression(), !1036)
  store i32 0, ptr %8, align 4, !dbg !1036
  br label %27, !dbg !1037

27:                                               ; preds = %36, %26
  %28 = load i32, ptr %8, align 4, !dbg !1038
  %29 = icmp slt i32 %28, 4, !dbg !1040
  br i1 %29, label %30, label %39, !dbg !1041

30:                                               ; preds = %27
  %31 = load i32, ptr %8, align 4, !dbg !1042
  %32 = sext i32 %31 to i64, !dbg !1043
  %33 = getelementptr inbounds [4 x i64], ptr %6, i64 0, i64 %32, !dbg !1043
  %34 = load i64, ptr %33, align 8, !dbg !1043
  %35 = call i32 @pthread_join(i64 noundef %34, ptr noundef null), !dbg !1044
  br label %36, !dbg !1044

36:                                               ; preds = %30
  %37 = load i32, ptr %8, align 4, !dbg !1045
  %38 = add nsw i32 %37, 1, !dbg !1045
  store i32 %38, ptr %8, align 4, !dbg !1045
  br label %27, !dbg !1046, !llvm.loop !1047

39:                                               ; preds = %27
  ret i32 0, !dbg !1049
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @thread(ptr noundef %0) #0 !dbg !1050 {
  %2 = alloca i1, align 1
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store ptr %0, ptr %9, align 8
    #dbg_declare(ptr %9, !1053, !DIExpression(), !1054)
    #dbg_declare(ptr %10, !1055, !DIExpression(), !1056)
  %13 = load ptr, ptr %9, align 8, !dbg !1057
  store ptr %13, ptr %10, align 8, !dbg !1056
  %14 = load ptr, ptr %10, align 8, !dbg !1058
  store ptr %14, ptr %5, align 8
    #dbg_declare(ptr %5, !1059, !DIExpression(), !1065)
  store ptr null, ptr %6, align 8
    #dbg_declare(ptr %6, !1067, !DIExpression(), !1068)
    #dbg_declare(ptr %7, !1069, !DIExpression(), !1070)
  %15 = load ptr, ptr %5, align 8, !dbg !1071
  %16 = getelementptr inbounds %struct.ck_epoch_record, ptr %15, i32 0, i32 1, !dbg !1072
  %17 = load ptr, ptr %16, align 8, !dbg !1072
  store ptr %17, ptr %7, align 8, !dbg !1070
  %18 = load ptr, ptr %5, align 8, !dbg !1073
  %19 = getelementptr inbounds %struct.ck_epoch_record, ptr %18, i32 0, i32 4, !dbg !1075
  %20 = load i32, ptr %19, align 8, !dbg !1075
  %21 = icmp eq i32 %20, 0, !dbg !1076
  br i1 %21, label %22, label %30, !dbg !1077

22:                                               ; preds = %1
    #dbg_declare(ptr %8, !1078, !DIExpression(), !1080)
  %23 = load ptr, ptr %5, align 8, !dbg !1081
  %24 = getelementptr inbounds %struct.ck_epoch_record, ptr %23, i32 0, i32 4, !dbg !1081
  call void @ck_pr_md_store_uint(ptr noundef %24, i32 noundef 1), !dbg !1081
  call void @ck_pr_fence_memory(), !dbg !1082
  %25 = load ptr, ptr %7, align 8, !dbg !1083
  %26 = call i32 @ck_pr_md_load_uint(ptr noundef %25), !dbg !1083
  store i32 %26, ptr %8, align 4, !dbg !1084
  %27 = load ptr, ptr %5, align 8, !dbg !1085
  %28 = getelementptr inbounds %struct.ck_epoch_record, ptr %27, i32 0, i32 3, !dbg !1085
  %29 = load i32, ptr %8, align 4, !dbg !1085
  call void @ck_pr_md_store_uint(ptr noundef %28, i32 noundef %29), !dbg !1085
  br label %37, !dbg !1086

30:                                               ; preds = %1
  %31 = load ptr, ptr %5, align 8, !dbg !1087
  %32 = getelementptr inbounds %struct.ck_epoch_record, ptr %31, i32 0, i32 4, !dbg !1087
  %33 = load ptr, ptr %5, align 8, !dbg !1087
  %34 = getelementptr inbounds %struct.ck_epoch_record, ptr %33, i32 0, i32 4, !dbg !1087
  %35 = load i32, ptr %34, align 8, !dbg !1087
  %36 = add i32 %35, 1, !dbg !1087
  call void @ck_pr_md_store_uint(ptr noundef %32, i32 noundef %36), !dbg !1087
  br label %37

37:                                               ; preds = %30, %22
  %38 = load ptr, ptr %6, align 8, !dbg !1089
  %39 = icmp ne ptr %38, null, !dbg !1091
  br i1 %39, label %40, label %43, !dbg !1092

40:                                               ; preds = %37
  %41 = load ptr, ptr %5, align 8, !dbg !1093
  %42 = load ptr, ptr %6, align 8, !dbg !1094
  call void @_ck_epoch_addref(ptr noundef %41, ptr noundef %42), !dbg !1095
  br label %43, !dbg !1095

43:                                               ; preds = %37, %40
    #dbg_declare(ptr %11, !1096, !DIExpression(), !1097)
  %44 = call i32 @ck_pr_md_load_uint(ptr noundef @stack_epoch), !dbg !1098
  store i32 %44, ptr %11, align 4, !dbg !1097
    #dbg_declare(ptr %12, !1099, !DIExpression(), !1100)
  %45 = load ptr, ptr %10, align 8, !dbg !1101
  %46 = getelementptr inbounds %struct.ck_epoch_record, ptr %45, i32 0, i32 3, !dbg !1101
  %47 = call i32 @ck_pr_md_load_uint(ptr noundef %46), !dbg !1101
  store i32 %47, ptr %12, align 4, !dbg !1100
  %48 = load ptr, ptr %10, align 8, !dbg !1102
  store ptr %48, ptr %3, align 8
    #dbg_declare(ptr %3, !1103, !DIExpression(), !1107)
  store ptr null, ptr %4, align 8
    #dbg_declare(ptr %4, !1109, !DIExpression(), !1110)
  call void @ck_pr_fence_release(), !dbg !1111
  %49 = load ptr, ptr %3, align 8, !dbg !1112
  %50 = getelementptr inbounds %struct.ck_epoch_record, ptr %49, i32 0, i32 4, !dbg !1112
  %51 = load ptr, ptr %3, align 8, !dbg !1112
  %52 = getelementptr inbounds %struct.ck_epoch_record, ptr %51, i32 0, i32 4, !dbg !1112
  %53 = load i32, ptr %52, align 8, !dbg !1112
  %54 = sub i32 %53, 1, !dbg !1112
  call void @ck_pr_md_store_uint(ptr noundef %50, i32 noundef %54), !dbg !1112
  %55 = load ptr, ptr %4, align 8, !dbg !1113
  %56 = icmp ne ptr %55, null, !dbg !1115
  br i1 %56, label %57, label %61, !dbg !1116

57:                                               ; preds = %43
  %58 = load ptr, ptr %3, align 8, !dbg !1117
  %59 = load ptr, ptr %4, align 8, !dbg !1118
  %60 = call i1 @_ck_epoch_delref(ptr noundef %58, ptr noundef %59), !dbg !1119
  store i1 %60, ptr %2, align 1, !dbg !1120
  br label %66, !dbg !1120

61:                                               ; preds = %43
  %62 = load ptr, ptr %3, align 8, !dbg !1121
  %63 = getelementptr inbounds %struct.ck_epoch_record, ptr %62, i32 0, i32 4, !dbg !1122
  %64 = load i32, ptr %63, align 8, !dbg !1122
  %65 = icmp eq i32 %64, 0, !dbg !1123
  store i1 %65, ptr %2, align 1, !dbg !1124
  br label %66, !dbg !1124

66:                                               ; preds = %57, %61
  %67 = load i1, ptr %2, align 1, !dbg !1125
  %68 = load i32, ptr %12, align 4, !dbg !1126
  %69 = icmp eq i32 %68, 1, !dbg !1126
  br i1 %69, label %70, label %73, !dbg !1126

70:                                               ; preds = %66
  %71 = load i32, ptr %11, align 4, !dbg !1126
  %72 = icmp eq i32 %71, 3, !dbg !1126
  br i1 %72, label %74, label %73, !dbg !1129

73:                                               ; preds = %70, %66
  br label %75, !dbg !1129

74:                                               ; preds = %70
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 24, ptr noundef @__PRETTY_FUNCTION__.thread) #6, !dbg !1126
  unreachable, !dbg !1126

75:                                               ; preds = %73
  %76 = load ptr, ptr %10, align 8, !dbg !1130
  %77 = call i1 @ck_epoch_poll(ptr noundef %76), !dbg !1131
  ret ptr null, !dbg !1132
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_acqrel() #0 !dbg !1133 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #5, !dbg !1134, !srcloc !1135
  ret void, !dbg !1134
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_store() #0 !dbg !1136 {
  call void asm sideeffect "dmb ishst", "r,~{memory}"(i32 0) #5, !dbg !1137, !srcloc !1138
  ret void, !dbg !1137
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_load() #0 !dbg !1139 {
  call void asm sideeffect "dmb ishld", "r,~{memory}"(i32 0) #5, !dbg !1140, !srcloc !1141
  ret void, !dbg !1140
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_pr_md_load_ptr(ptr noundef %0) #0 !dbg !1142 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !1145, !DIExpression(), !1146)
    #dbg_declare(ptr %3, !1147, !DIExpression(), !1146)
  store i64 0, ptr %3, align 8, !dbg !1146
  %4 = load ptr, ptr %2, align 8, !dbg !1146
  %5 = call i64 asm sideeffect "ldr $0, [$1]\0A", "=r,r,~{memory}"(ptr %4) #5, !dbg !1146, !srcloc !1148
  store i64 %5, ptr %3, align 8, !dbg !1146
  %6 = load i64, ptr %3, align 8, !dbg !1146
  %7 = inttoptr i64 %6 to ptr, !dbg !1146
  ret ptr %7, !dbg !1146
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @ck_pr_cas_ptr_value(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 !dbg !1149 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
    #dbg_declare(ptr %5, !1152, !DIExpression(), !1153)
  store ptr %1, ptr %6, align 8
    #dbg_declare(ptr %6, !1154, !DIExpression(), !1153)
  store ptr %2, ptr %7, align 8
    #dbg_declare(ptr %7, !1155, !DIExpression(), !1153)
  store ptr %3, ptr %8, align 8
    #dbg_declare(ptr %8, !1156, !DIExpression(), !1153)
    #dbg_declare(ptr %9, !1157, !DIExpression(), !1153)
    #dbg_declare(ptr %10, !1158, !DIExpression(), !1153)
  %11 = load ptr, ptr %5, align 8, !dbg !1153
  %12 = load ptr, ptr %7, align 8, !dbg !1153
  %13 = load ptr, ptr %6, align 8, !dbg !1153
  %14 = call { ptr, ptr } asm sideeffect "1:\0Aldxr $0, [$2]\0Acmp  $0, $4\0Ab.ne 2f\0Astxr ${1:w}, $3, [$2]\0Acbnz ${1:w}, 1b\0A2:", "=&r,=&r,r,r,r,~{memory},~{cc}"(ptr %11, ptr %12, ptr %13) #5, !dbg !1153, !srcloc !1159
  %15 = extractvalue { ptr, ptr } %14, 0, !dbg !1153
  %16 = extractvalue { ptr, ptr } %14, 1, !dbg !1153
  store ptr %15, ptr %9, align 8, !dbg !1153
  store ptr %16, ptr %10, align 8, !dbg !1153
  %17 = load ptr, ptr %9, align 8, !dbg !1153
  %18 = load ptr, ptr %8, align 8, !dbg !1153
  store ptr %17, ptr %18, align 8, !dbg !1153
  %19 = load ptr, ptr %9, align 8, !dbg !1153
  %20 = load ptr, ptr %6, align 8, !dbg !1153
  %21 = icmp eq ptr %19, %20, !dbg !1153
  ret i1 %21, !dbg !1153
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_stack_batch_pop_upmc(ptr noundef %0) #0 !dbg !1160 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !1163, !DIExpression(), !1164)
    #dbg_declare(ptr %3, !1165, !DIExpression(), !1166)
  %4 = load ptr, ptr %2, align 8, !dbg !1167
  %5 = getelementptr inbounds %struct.ck_stack, ptr %4, i32 0, i32 0, !dbg !1168
  %6 = call ptr @ck_pr_fas_ptr(ptr noundef %5, ptr noundef null), !dbg !1169
  store ptr %6, ptr %3, align 8, !dbg !1170
  call void @ck_pr_fence_load(), !dbg !1171
  %7 = load ptr, ptr %3, align 8, !dbg !1172
  ret ptr %7, !dbg !1173
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_epoch_entry_container(ptr noundef %0) #0 !dbg !1174 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !1177, !DIExpression(), !1178)
  %3 = load ptr, ptr %2, align 8, !dbg !1178
  %4 = getelementptr inbounds i8, ptr %3, i64 -8, !dbg !1178
  ret ptr %4, !dbg !1178
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_stack_push_spnc(ptr noundef %0, ptr noundef %1) #0 !dbg !1179 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !1180, !DIExpression(), !1181)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !1182, !DIExpression(), !1183)
  %5 = load ptr, ptr %3, align 8, !dbg !1184
  %6 = getelementptr inbounds %struct.ck_stack, ptr %5, i32 0, i32 0, !dbg !1185
  %7 = load ptr, ptr %6, align 8, !dbg !1185
  %8 = load ptr, ptr %4, align 8, !dbg !1186
  %9 = getelementptr inbounds %struct.ck_stack_entry, ptr %8, i32 0, i32 0, !dbg !1187
  store ptr %7, ptr %9, align 8, !dbg !1188
  %10 = load ptr, ptr %4, align 8, !dbg !1189
  %11 = load ptr, ptr %3, align 8, !dbg !1190
  %12 = getelementptr inbounds %struct.ck_stack, ptr %11, i32 0, i32 0, !dbg !1191
  store ptr %10, ptr %12, align 8, !dbg !1192
  ret void, !dbg !1193
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_add_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !1194 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !1195, !DIExpression(), !1196)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !1197, !DIExpression(), !1196)
    #dbg_declare(ptr %5, !1198, !DIExpression(), !1196)
    #dbg_declare(ptr %6, !1199, !DIExpression(), !1196)
  %7 = load ptr, ptr %3, align 8, !dbg !1196
  %8 = load i32, ptr %4, align 4, !dbg !1196
  %9 = call { i32, i32 } asm sideeffect "1:ldxr ${0:w}, [$2]\0Aadd ${0:w}, ${0:w}, ${3:w}\0Astxr ${1:w}, ${0:w}, [$2]\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,r,~{memory},~{cc}"(ptr %7, i32 %8) #5, !dbg !1196, !srcloc !1200
  %10 = extractvalue { i32, i32 } %9, 0, !dbg !1196
  %11 = extractvalue { i32, i32 } %9, 1, !dbg !1196
  store i32 %10, ptr %5, align 4, !dbg !1196
  store i32 %11, ptr %6, align 4, !dbg !1196
  ret void, !dbg !1196
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_sub_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !1201 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !1202, !DIExpression(), !1203)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !1204, !DIExpression(), !1203)
    #dbg_declare(ptr %5, !1205, !DIExpression(), !1203)
    #dbg_declare(ptr %6, !1206, !DIExpression(), !1203)
  %7 = load ptr, ptr %3, align 8, !dbg !1203
  %8 = load i32, ptr %4, align 4, !dbg !1203
  %9 = call { i32, i32 } asm sideeffect "1:ldxr ${0:w}, [$2]\0Asub ${0:w}, ${0:w}, ${3:w}\0Astxr ${1:w}, ${0:w}, [$2]\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,r,~{memory},~{cc}"(ptr %7, i32 %8) #5, !dbg !1203, !srcloc !1207
  %10 = extractvalue { i32, i32 } %9, 0, !dbg !1203
  %11 = extractvalue { i32, i32 } %9, 1, !dbg !1203
  store i32 %10, ptr %5, align 4, !dbg !1203
  store i32 %11, ptr %6, align 4, !dbg !1203
  ret void, !dbg !1203
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_pr_fas_ptr(ptr noundef %0, ptr noundef %1) #0 !dbg !1208 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !1211, !DIExpression(), !1212)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !1213, !DIExpression(), !1212)
    #dbg_declare(ptr %5, !1214, !DIExpression(), !1212)
    #dbg_declare(ptr %6, !1215, !DIExpression(), !1212)
  %7 = load ptr, ptr %3, align 8, !dbg !1212
  %8 = load ptr, ptr %4, align 8, !dbg !1212
  %9 = call { ptr, ptr } asm sideeffect "1:ldxr $0, [$2]\0Astxr ${1:w}, $3, [$2]\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,r,~{memory},~{cc}"(ptr %7, ptr %8) #5, !dbg !1212, !srcloc !1216
  %10 = extractvalue { ptr, ptr } %9, 0, !dbg !1212
  %11 = extractvalue { ptr, ptr } %9, 1, !dbg !1212
  store ptr %10, ptr %5, align 8, !dbg !1212
  store ptr %11, ptr %6, align 8, !dbg !1212
  %12 = load ptr, ptr %5, align 8, !dbg !1212
  ret ptr %12, !dbg !1212
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_memory() #0 !dbg !1217 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #5, !dbg !1218, !srcloc !1219
  ret void, !dbg !1218
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_atomic_load() #0 !dbg !1220 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #5, !dbg !1221, !srcloc !1222
  ret void, !dbg !1221
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_release() #0 !dbg !1223 {
  call void @ck_pr_fence_strict_release(), !dbg !1224
  ret void, !dbg !1224
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_release() #0 !dbg !1225 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #5, !dbg !1226, !srcloc !1227
  ret void, !dbg !1226
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #5 = { nounwind }
attributes #6 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!100, !101, !102, !103, !104, !105, !106}
!llvm.ident = !{!107}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "stack_epoch", scope: !2, file: !3, line: 10, type: !99, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !11, globals: !79, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/ebr.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "3b6e5ded9817bbb1e26684db43e6a027")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 138, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "ck/src/ck_epoch.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "6acf017f2c970ef5b9eb888b55a36640")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10}
!9 = !DIEnumerator(name: "CK_EPOCH_STATE_USED", value: 0)
!10 = !DIEnumerator(name: "CK_EPOCH_STATE_FREE", value: 1)
!11 = !{!12, !13, !14, !7, !15, !38, !62, !25, !65, !66, !77}
!12 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_epoch_record", file: !17, line: 85, size: 1536, align: 512, elements: !18)
!17 = !DIFile(filename: "ck/include/ck_epoch.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "2210cffd498b468d38353410cd7d3066")
!18 = !{!19, !26, !40, !41, !42, !43, !54, !55, !56, !57, !58}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "record_next", scope: !16, file: !17, line: 86, baseType: !20, size: 64)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_stack_entry_t", file: !21, line: 38, baseType: !22)
!21 = !DIFile(filename: "ck/include/ck_stack.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "19674f5fb31e41969a7583ca1d1160b2")
!22 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_stack_entry", file: !21, line: 35, size: 64, elements: !23)
!23 = !{!24}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !22, file: !21, line: 36, baseType: !25, size: 64)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "global", scope: !16, file: !17, line: 87, baseType: !27, size: 64, offset: 64)
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_epoch", file: !17, line: 102, size: 192, elements: !29)
!29 = !{!30, !31, !32}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "epoch", scope: !28, file: !17, line: 103, baseType: !7, size: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "n_free", scope: !28, file: !17, line: 104, baseType: !7, size: 32, offset: 32)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "records", scope: !28, file: !17, line: 105, baseType: !33, size: 128, offset: 64)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_stack_t", file: !21, line: 44, baseType: !34)
!34 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_stack", file: !21, line: 40, size: 128, elements: !35)
!35 = !{!36, !37}
!36 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !34, file: !21, line: 41, baseType: !25, size: 64)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "generation", scope: !34, file: !21, line: 42, baseType: !38, size: 64, offset: 64)
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!39 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !16, file: !17, line: 88, baseType: !7, size: 32, offset: 128)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "epoch", scope: !16, file: !17, line: 89, baseType: !7, size: 32, offset: 160)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !16, file: !17, line: 90, baseType: !7, size: 32, offset: 192)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "local", scope: !16, file: !17, line: 93, baseType: !44, size: 128, align: 512, offset: 512)
!44 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !16, file: !17, line: 91, size: 128, elements: !45)
!45 = !{!46}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "bucket", scope: !44, file: !17, line: 92, baseType: !47, size: 128)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 128, elements: !52)
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_epoch_ref", file: !17, line: 80, size: 64, elements: !49)
!49 = !{!50, !51}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "epoch", scope: !48, file: !17, line: 81, baseType: !7, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !48, file: !17, line: 82, baseType: !7, size: 32, offset: 32)
!52 = !{!53}
!53 = !DISubrange(count: 2)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "n_pending", scope: !16, file: !17, line: 94, baseType: !7, size: 32, offset: 640)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "n_peak", scope: !16, file: !17, line: 95, baseType: !7, size: 32, offset: 672)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "n_dispatch", scope: !16, file: !17, line: 96, baseType: !7, size: 32, offset: 704)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "ct", scope: !16, file: !17, line: 97, baseType: !13, size: 64, offset: 768)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "pending", scope: !16, file: !17, line: 98, baseType: !59, size: 512, offset: 832)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 512, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 4)
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 64)
!64 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!67 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_epoch_entry", file: !17, line: 60, size: 128, elements: !68)
!68 = !{!69, !76}
!69 = !DIDerivedType(tag: DW_TAG_member, name: "function", scope: !67, file: !17, line: 61, baseType: !70, size: 64)
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 64)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_epoch_cb_t", file: !17, line: 54, baseType: !72)
!72 = !DISubroutineType(types: !73)
!73 = !{null, !74}
!74 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !75, size: 64)
!75 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_epoch_entry_t", file: !17, line: 53, baseType: !67)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "stack_entry", scope: !67, file: !17, line: 62, baseType: !20, size: 64, offset: 64)
!77 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !78, size: 64)
!78 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_epoch_record_t", file: !17, line: 100, baseType: !16)
!79 = !{!0, !80, !83, !88, !93}
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(name: "records", scope: !2, file: !3, line: 31, type: !82, isLocal: false, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !78, size: 6144, align: 512, elements: !60)
!83 = !DIGlobalVariableExpression(var: !84, expr: !DIExpression())
!84 = distinct !DIGlobalVariable(scope: null, file: !3, line: 24, type: !85, isLocal: true, isDefinition: true)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 328, elements: !86)
!86 = !{!87}
!87 = !DISubrange(count: 41)
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(scope: null, file: !3, line: 24, type: !90, isLocal: true, isDefinition: true)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 160, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 20)
!93 = !DIGlobalVariableExpression(var: !94, expr: !DIExpression())
!94 = distinct !DIGlobalVariable(scope: null, file: !3, line: 24, type: !95, isLocal: true, isDefinition: true)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !96, size: 168, elements: !97)
!96 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !39)
!97 = !{!98}
!98 = !DISubrange(count: 21)
!99 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_epoch_t", file: !17, line: 107, baseType: !28)
!100 = !{i32 7, !"Dwarf Version", i32 5}
!101 = !{i32 2, !"Debug Info Version", i32 3}
!102 = !{i32 1, !"wchar_size", i32 4}
!103 = !{i32 8, !"PIC Level", i32 2}
!104 = !{i32 7, !"PIE Level", i32 2}
!105 = !{i32 7, !"uwtable", i32 2}
!106 = !{i32 7, !"frame-pointer", i32 1}
!107 = !{!"Debian clang version 19.1.7 (3+b1)"}
!108 = distinct !DISubprogram(name: "_ck_epoch_delref", scope: !6, file: !6, line: 151, type: !109, scopeLine: 153, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !116)
!109 = !DISubroutineType(types: !110)
!110 = !{!111, !15, !112}
!111 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!113 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_epoch_section", file: !17, line: 69, size: 32, elements: !114)
!114 = !{!115}
!115 = !DIDerivedType(tag: DW_TAG_member, name: "bucket", scope: !113, file: !17, line: 70, baseType: !7, size: 32)
!116 = !{}
!117 = !DILocalVariable(name: "record", arg: 1, scope: !108, file: !6, line: 151, type: !15)
!118 = !DILocation(line: 151, column: 42, scope: !108)
!119 = !DILocalVariable(name: "section", arg: 2, scope: !108, file: !6, line: 152, type: !112)
!120 = !DILocation(line: 152, column: 30, scope: !108)
!121 = !DILocalVariable(name: "current", scope: !108, file: !6, line: 154, type: !122)
!122 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 64)
!123 = !DILocation(line: 154, column: 23, scope: !108)
!124 = !DILocalVariable(name: "other", scope: !108, file: !6, line: 154, type: !122)
!125 = !DILocation(line: 154, column: 33, scope: !108)
!126 = !DILocalVariable(name: "i", scope: !108, file: !6, line: 155, type: !7)
!127 = !DILocation(line: 155, column: 15, scope: !108)
!128 = !DILocation(line: 155, column: 19, scope: !108)
!129 = !DILocation(line: 155, column: 28, scope: !108)
!130 = !DILocation(line: 157, column: 13, scope: !108)
!131 = !DILocation(line: 157, column: 21, scope: !108)
!132 = !DILocation(line: 157, column: 27, scope: !108)
!133 = !DILocation(line: 157, column: 34, scope: !108)
!134 = !DILocation(line: 157, column: 10, scope: !108)
!135 = !DILocation(line: 158, column: 2, scope: !108)
!136 = !DILocation(line: 158, column: 11, scope: !108)
!137 = !DILocation(line: 158, column: 16, scope: !108)
!138 = !DILocation(line: 160, column: 6, scope: !139)
!139 = distinct !DILexicalBlock(scope: !108, file: !6, line: 160, column: 6)
!140 = !DILocation(line: 160, column: 15, scope: !139)
!141 = !DILocation(line: 160, column: 21, scope: !139)
!142 = !DILocation(line: 160, column: 6, scope: !108)
!143 = !DILocation(line: 161, column: 3, scope: !139)
!144 = !DILocation(line: 172, column: 11, scope: !108)
!145 = !DILocation(line: 172, column: 19, scope: !108)
!146 = !DILocation(line: 172, column: 25, scope: !108)
!147 = !DILocation(line: 172, column: 33, scope: !108)
!148 = !DILocation(line: 172, column: 35, scope: !108)
!149 = !DILocation(line: 172, column: 40, scope: !108)
!150 = !DILocation(line: 172, column: 8, scope: !108)
!151 = !DILocation(line: 173, column: 6, scope: !152)
!152 = distinct !DILexicalBlock(scope: !108, file: !6, line: 173, column: 6)
!153 = !DILocation(line: 173, column: 13, scope: !152)
!154 = !DILocation(line: 173, column: 19, scope: !152)
!155 = !DILocation(line: 173, column: 23, scope: !152)
!156 = !DILocation(line: 174, column: 13, scope: !152)
!157 = !DILocation(line: 174, column: 22, scope: !152)
!158 = !DILocation(line: 174, column: 30, scope: !152)
!159 = !DILocation(line: 174, column: 37, scope: !152)
!160 = !DILocation(line: 174, column: 28, scope: !152)
!161 = !DILocation(line: 174, column: 44, scope: !152)
!162 = !DILocation(line: 173, column: 6, scope: !108)
!163 = !DILocation(line: 179, column: 3, scope: !164)
!164 = distinct !DILexicalBlock(scope: !152, file: !6, line: 174, column: 50)
!165 = !DILocation(line: 180, column: 2, scope: !164)
!166 = !DILocation(line: 182, column: 2, scope: !108)
!167 = !DILocation(line: 183, column: 1, scope: !108)
!168 = distinct !DISubprogram(name: "ck_pr_md_store_uint", scope: !169, file: !169, line: 168, type: !170, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!169 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "541343f389e38ab223846ef61e08c7c6")
!170 = !DISubroutineType(types: !171)
!171 = !{null, !14, !7}
!172 = !DILocalVariable(name: "target", arg: 1, scope: !168, file: !169, line: 168, type: !14)
!173 = !DILocation(line: 168, column: 1, scope: !168)
!174 = !DILocalVariable(name: "v", arg: 2, scope: !168, file: !169, line: 168, type: !7)
!175 = !{i64 2147725957}
!176 = distinct !DISubprogram(name: "_ck_epoch_addref", scope: !6, file: !6, line: 186, type: !177, scopeLine: 188, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !116)
!177 = !DISubroutineType(types: !178)
!178 = !{null, !15, !112}
!179 = !DILocalVariable(name: "record", arg: 1, scope: !176, file: !6, line: 186, type: !15)
!180 = !DILocation(line: 186, column: 42, scope: !176)
!181 = !DILocalVariable(name: "section", arg: 2, scope: !176, file: !6, line: 187, type: !112)
!182 = !DILocation(line: 187, column: 30, scope: !176)
!183 = !DILocalVariable(name: "global", scope: !176, file: !6, line: 189, type: !27)
!184 = !DILocation(line: 189, column: 19, scope: !176)
!185 = !DILocation(line: 189, column: 28, scope: !176)
!186 = !DILocation(line: 189, column: 36, scope: !176)
!187 = !DILocalVariable(name: "ref", scope: !176, file: !6, line: 190, type: !122)
!188 = !DILocation(line: 190, column: 23, scope: !176)
!189 = !DILocalVariable(name: "epoch", scope: !176, file: !6, line: 191, type: !7)
!190 = !DILocation(line: 191, column: 15, scope: !176)
!191 = !DILocalVariable(name: "i", scope: !176, file: !6, line: 191, type: !7)
!192 = !DILocation(line: 191, column: 22, scope: !176)
!193 = !DILocation(line: 193, column: 10, scope: !176)
!194 = !DILocation(line: 193, column: 8, scope: !176)
!195 = !DILocation(line: 194, column: 6, scope: !176)
!196 = !DILocation(line: 194, column: 12, scope: !176)
!197 = !DILocation(line: 194, column: 4, scope: !176)
!198 = !DILocation(line: 195, column: 9, scope: !176)
!199 = !DILocation(line: 195, column: 17, scope: !176)
!200 = !DILocation(line: 195, column: 23, scope: !176)
!201 = !DILocation(line: 195, column: 30, scope: !176)
!202 = !DILocation(line: 195, column: 6, scope: !176)
!203 = !DILocation(line: 197, column: 6, scope: !204)
!204 = distinct !DILexicalBlock(scope: !176, file: !6, line: 197, column: 6)
!205 = !DILocation(line: 197, column: 11, scope: !204)
!206 = !DILocation(line: 197, column: 16, scope: !204)
!207 = !DILocation(line: 197, column: 19, scope: !204)
!208 = !DILocation(line: 197, column: 6, scope: !176)
!209 = !DILocalVariable(name: "previous", scope: !210, file: !6, line: 199, type: !122)
!210 = distinct !DILexicalBlock(scope: !204, file: !6, line: 197, column: 25)
!211 = !DILocation(line: 199, column: 24, scope: !210)
!212 = !DILocation(line: 211, column: 15, scope: !210)
!213 = !DILocation(line: 211, column: 23, scope: !210)
!214 = !DILocation(line: 211, column: 29, scope: !210)
!215 = !DILocation(line: 211, column: 37, scope: !210)
!216 = !DILocation(line: 211, column: 39, scope: !210)
!217 = !DILocation(line: 211, column: 44, scope: !210)
!218 = !DILocation(line: 211, column: 12, scope: !210)
!219 = !DILocation(line: 213, column: 7, scope: !220)
!220 = distinct !DILexicalBlock(scope: !210, file: !6, line: 213, column: 7)
!221 = !DILocation(line: 213, column: 17, scope: !220)
!222 = !DILocation(line: 213, column: 23, scope: !220)
!223 = !DILocation(line: 213, column: 7, scope: !210)
!224 = !DILocation(line: 214, column: 4, scope: !220)
!225 = !DILocation(line: 221, column: 16, scope: !210)
!226 = !DILocation(line: 221, column: 3, scope: !210)
!227 = !DILocation(line: 221, column: 8, scope: !210)
!228 = !DILocation(line: 221, column: 14, scope: !210)
!229 = !DILocation(line: 222, column: 2, scope: !210)
!230 = !DILocation(line: 224, column: 20, scope: !176)
!231 = !DILocation(line: 224, column: 2, scope: !176)
!232 = !DILocation(line: 224, column: 11, scope: !176)
!233 = !DILocation(line: 224, column: 18, scope: !176)
!234 = !DILocation(line: 225, column: 2, scope: !176)
!235 = distinct !DISubprogram(name: "ck_pr_md_load_uint", scope: !169, file: !169, line: 123, type: !236, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!236 = !DISubroutineType(types: !237)
!237 = !{!7, !238}
!238 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !239, size: 64)
!239 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!240 = !DILocalVariable(name: "target", arg: 1, scope: !235, file: !169, line: 123, type: !238)
!241 = !DILocation(line: 123, column: 1, scope: !235)
!242 = !DILocalVariable(name: "r", scope: !235, file: !169, line: 123, type: !243)
!243 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!244 = !{i64 2147722270}
!245 = distinct !DISubprogram(name: "ck_pr_fence_acqrel", scope: !246, file: !246, line: 121, type: !247, scopeLine: 121, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!246 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!247 = !DISubroutineType(types: !248)
!248 = !{null}
!249 = !DILocation(line: 121, column: 1, scope: !245)
!250 = distinct !DISubprogram(name: "ck_epoch_init", scope: !6, file: !6, line: 229, type: !251, scopeLine: 230, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !116)
!251 = !DISubroutineType(types: !252)
!252 = !{null, !27}
!253 = !DILocalVariable(name: "global", arg: 1, scope: !250, file: !6, line: 229, type: !27)
!254 = !DILocation(line: 229, column: 32, scope: !250)
!255 = !DILocation(line: 232, column: 17, scope: !250)
!256 = !DILocation(line: 232, column: 25, scope: !250)
!257 = !DILocation(line: 232, column: 2, scope: !250)
!258 = !DILocation(line: 233, column: 2, scope: !250)
!259 = !DILocation(line: 233, column: 10, scope: !250)
!260 = !DILocation(line: 233, column: 16, scope: !250)
!261 = !DILocation(line: 234, column: 2, scope: !250)
!262 = !DILocation(line: 234, column: 10, scope: !250)
!263 = !DILocation(line: 234, column: 17, scope: !250)
!264 = !DILocation(line: 235, column: 2, scope: !250)
!265 = !DILocation(line: 236, column: 2, scope: !250)
!266 = distinct !DISubprogram(name: "ck_stack_init", scope: !21, file: !21, line: 334, type: !267, scopeLine: 335, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!267 = !DISubroutineType(types: !268)
!268 = !{null, !269}
!269 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!270 = !DILocalVariable(name: "stack", arg: 1, scope: !266, file: !21, line: 334, type: !269)
!271 = !DILocation(line: 334, column: 32, scope: !266)
!272 = !DILocation(line: 337, column: 2, scope: !266)
!273 = !DILocation(line: 337, column: 9, scope: !266)
!274 = !DILocation(line: 337, column: 14, scope: !266)
!275 = !DILocation(line: 338, column: 2, scope: !266)
!276 = !DILocation(line: 338, column: 9, scope: !266)
!277 = !DILocation(line: 338, column: 20, scope: !266)
!278 = !DILocation(line: 339, column: 2, scope: !266)
!279 = distinct !DISubprogram(name: "ck_pr_fence_store", scope: !246, file: !246, line: 117, type: !247, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!280 = !DILocation(line: 117, column: 1, scope: !279)
!281 = distinct !DISubprogram(name: "ck_epoch_recycle", scope: !6, file: !6, line: 240, type: !282, scopeLine: 241, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !116)
!282 = !DISubroutineType(types: !283)
!283 = !{!77, !27, !13}
!284 = !DILocalVariable(name: "global", arg: 1, scope: !281, file: !6, line: 240, type: !27)
!285 = !DILocation(line: 240, column: 35, scope: !281)
!286 = !DILocalVariable(name: "ct", arg: 2, scope: !281, file: !6, line: 240, type: !13)
!287 = !DILocation(line: 240, column: 49, scope: !281)
!288 = !DILocalVariable(name: "record", scope: !281, file: !6, line: 242, type: !15)
!289 = !DILocation(line: 242, column: 26, scope: !281)
!290 = !DILocalVariable(name: "cursor", scope: !281, file: !6, line: 243, type: !291)
!291 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!292 = !DILocation(line: 243, column: 20, scope: !281)
!293 = !DILocalVariable(name: "state", scope: !281, file: !6, line: 244, type: !7)
!294 = !DILocation(line: 244, column: 15, scope: !281)
!295 = !DILocation(line: 246, column: 6, scope: !296)
!296 = distinct !DILexicalBlock(scope: !281, file: !6, line: 246, column: 6)
!297 = !DILocation(line: 246, column: 39, scope: !296)
!298 = !DILocation(line: 246, column: 6, scope: !281)
!299 = !DILocation(line: 247, column: 3, scope: !296)
!300 = !DILocation(line: 249, column: 2, scope: !301)
!301 = distinct !DILexicalBlock(scope: !281, file: !6, line: 249, column: 2)
!302 = !DILocation(line: 249, column: 2, scope: !303)
!303 = distinct !DILexicalBlock(scope: !301, file: !6, line: 249, column: 2)
!304 = !DILocation(line: 250, column: 38, scope: !305)
!305 = distinct !DILexicalBlock(scope: !303, file: !6, line: 249, column: 45)
!306 = !DILocation(line: 250, column: 12, scope: !305)
!307 = !DILocation(line: 250, column: 10, scope: !305)
!308 = !DILocation(line: 252, column: 7, scope: !309)
!309 = distinct !DILexicalBlock(scope: !305, file: !6, line: 252, column: 7)
!310 = !DILocation(line: 252, column: 39, scope: !309)
!311 = !DILocation(line: 252, column: 7, scope: !305)
!312 = !DILocation(line: 254, column: 4, scope: !313)
!313 = distinct !DILexicalBlock(scope: !309, file: !6, line: 252, column: 63)
!314 = !DILocation(line: 255, column: 28, scope: !313)
!315 = !DILocation(line: 255, column: 36, scope: !313)
!316 = !DILocation(line: 255, column: 12, scope: !313)
!317 = !DILocation(line: 255, column: 10, scope: !313)
!318 = !DILocation(line: 257, column: 8, scope: !319)
!319 = distinct !DILexicalBlock(scope: !313, file: !6, line: 257, column: 8)
!320 = !DILocation(line: 257, column: 14, scope: !319)
!321 = !DILocation(line: 257, column: 8, scope: !313)
!322 = !DILocation(line: 258, column: 21, scope: !323)
!323 = distinct !DILexicalBlock(scope: !319, file: !6, line: 257, column: 38)
!324 = !DILocation(line: 258, column: 29, scope: !323)
!325 = !DILocation(line: 258, column: 5, scope: !323)
!326 = !DILocation(line: 259, column: 5, scope: !323)
!327 = !DILocation(line: 265, column: 12, scope: !323)
!328 = !DILocation(line: 265, column: 5, scope: !323)
!329 = !DILocation(line: 267, column: 3, scope: !313)
!330 = !DILocation(line: 268, column: 2, scope: !305)
!331 = distinct !{!331, !300, !332, !333}
!332 = !DILocation(line: 268, column: 2, scope: !301)
!333 = !{!"llvm.loop.mustprogress"}
!334 = !DILocation(line: 270, column: 2, scope: !281)
!335 = !DILocation(line: 271, column: 1, scope: !281)
!336 = distinct !DISubprogram(name: "ck_epoch_record_container", scope: !6, file: !6, line: 143, type: !337, scopeLine: 143, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!337 = !DISubroutineType(types: !338)
!338 = !{!15, !291}
!339 = !DILocalVariable(name: "p", arg: 1, scope: !336, file: !6, line: 143, type: !291)
!340 = !DILocation(line: 143, column: 1, scope: !336)
!341 = distinct !DISubprogram(name: "ck_pr_fence_load", scope: !246, file: !246, line: 116, type: !247, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!342 = !DILocation(line: 116, column: 1, scope: !341)
!343 = distinct !DISubprogram(name: "ck_pr_fas_uint", scope: !344, file: !344, line: 185, type: !345, scopeLine: 185, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!344 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "160d18a1868c18992404828503f926eb")
!345 = !DISubroutineType(types: !346)
!346 = !{!7, !14, !7}
!347 = !DILocalVariable(name: "target", arg: 1, scope: !343, file: !344, line: 185, type: !14)
!348 = !DILocation(line: 185, column: 1, scope: !343)
!349 = !DILocalVariable(name: "v", arg: 2, scope: !343, file: !344, line: 185, type: !7)
!350 = !DILocalVariable(name: "previous", scope: !343, file: !344, line: 185, type: !7)
!351 = !DILocalVariable(name: "tmp", scope: !343, file: !344, line: 185, type: !7)
!352 = !{i64 2147767443, i64 2147767556, i64 2147767627}
!353 = distinct !DISubprogram(name: "ck_pr_dec_uint", scope: !344, file: !344, line: 225, type: !354, scopeLine: 225, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!354 = !DISubroutineType(types: !355)
!355 = !{null, !14}
!356 = !DILocalVariable(name: "target", arg: 1, scope: !353, file: !344, line: 225, type: !14)
!357 = !DILocation(line: 225, column: 1, scope: !353)
!358 = !DILocalVariable(name: "previous", scope: !353, file: !344, line: 225, type: !7)
!359 = !DILocalVariable(name: "tmp", scope: !353, file: !344, line: 225, type: !7)
!360 = !{i64 2147780656, i64 2147781245, i64 2147780818, i64 2147780890}
!361 = distinct !DISubprogram(name: "ck_pr_md_store_ptr", scope: !169, file: !169, line: 159, type: !362, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!362 = !DISubroutineType(types: !363)
!363 = !{null, !13, !63}
!364 = !DILocalVariable(name: "target", arg: 1, scope: !361, file: !169, line: 159, type: !13)
!365 = !DILocation(line: 159, column: 1, scope: !361)
!366 = !DILocalVariable(name: "v", arg: 2, scope: !361, file: !169, line: 159, type: !63)
!367 = !{i64 2147724054}
!368 = distinct !DISubprogram(name: "ck_epoch_register", scope: !6, file: !6, line: 274, type: !369, scopeLine: 276, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !116)
!369 = !DISubroutineType(types: !370)
!370 = !{null, !27, !15, !13}
!371 = !DILocalVariable(name: "global", arg: 1, scope: !368, file: !6, line: 274, type: !27)
!372 = !DILocation(line: 274, column: 36, scope: !368)
!373 = !DILocalVariable(name: "record", arg: 2, scope: !368, file: !6, line: 274, type: !15)
!374 = !DILocation(line: 274, column: 68, scope: !368)
!375 = !DILocalVariable(name: "ct", arg: 3, scope: !368, file: !6, line: 275, type: !13)
!376 = !DILocation(line: 275, column: 11, scope: !368)
!377 = !DILocalVariable(name: "i", scope: !368, file: !6, line: 277, type: !378)
!378 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !379, line: 18, baseType: !380)
!379 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!380 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!381 = !DILocation(line: 277, column: 9, scope: !368)
!382 = !DILocation(line: 279, column: 19, scope: !368)
!383 = !DILocation(line: 279, column: 2, scope: !368)
!384 = !DILocation(line: 279, column: 10, scope: !368)
!385 = !DILocation(line: 279, column: 17, scope: !368)
!386 = !DILocation(line: 280, column: 2, scope: !368)
!387 = !DILocation(line: 280, column: 10, scope: !368)
!388 = !DILocation(line: 280, column: 16, scope: !368)
!389 = !DILocation(line: 281, column: 2, scope: !368)
!390 = !DILocation(line: 281, column: 10, scope: !368)
!391 = !DILocation(line: 281, column: 17, scope: !368)
!392 = !DILocation(line: 282, column: 2, scope: !368)
!393 = !DILocation(line: 282, column: 10, scope: !368)
!394 = !DILocation(line: 282, column: 16, scope: !368)
!395 = !DILocation(line: 283, column: 2, scope: !368)
!396 = !DILocation(line: 283, column: 10, scope: !368)
!397 = !DILocation(line: 283, column: 21, scope: !368)
!398 = !DILocation(line: 284, column: 2, scope: !368)
!399 = !DILocation(line: 284, column: 10, scope: !368)
!400 = !DILocation(line: 284, column: 17, scope: !368)
!401 = !DILocation(line: 285, column: 2, scope: !368)
!402 = !DILocation(line: 285, column: 10, scope: !368)
!403 = !DILocation(line: 285, column: 20, scope: !368)
!404 = !DILocation(line: 286, column: 15, scope: !368)
!405 = !DILocation(line: 286, column: 2, scope: !368)
!406 = !DILocation(line: 286, column: 10, scope: !368)
!407 = !DILocation(line: 286, column: 13, scope: !368)
!408 = !DILocation(line: 287, column: 10, scope: !368)
!409 = !DILocation(line: 287, column: 18, scope: !368)
!410 = !DILocation(line: 287, column: 2, scope: !368)
!411 = !DILocation(line: 289, column: 9, scope: !412)
!412 = distinct !DILexicalBlock(scope: !368, file: !6, line: 289, column: 2)
!413 = !DILocation(line: 289, column: 7, scope: !412)
!414 = !DILocation(line: 289, column: 14, scope: !415)
!415 = distinct !DILexicalBlock(scope: !412, file: !6, line: 289, column: 2)
!416 = !DILocation(line: 289, column: 16, scope: !415)
!417 = !DILocation(line: 289, column: 2, scope: !412)
!418 = !DILocation(line: 290, column: 18, scope: !415)
!419 = !DILocation(line: 290, column: 26, scope: !415)
!420 = !DILocation(line: 290, column: 34, scope: !415)
!421 = !DILocation(line: 290, column: 3, scope: !415)
!422 = !DILocation(line: 289, column: 36, scope: !415)
!423 = !DILocation(line: 289, column: 2, scope: !415)
!424 = distinct !{!424, !417, !425, !333}
!425 = !DILocation(line: 290, column: 36, scope: !412)
!426 = !DILocation(line: 292, column: 2, scope: !368)
!427 = !DILocation(line: 293, column: 22, scope: !368)
!428 = !DILocation(line: 293, column: 30, scope: !368)
!429 = !DILocation(line: 293, column: 40, scope: !368)
!430 = !DILocation(line: 293, column: 48, scope: !368)
!431 = !DILocation(line: 293, column: 2, scope: !368)
!432 = !DILocation(line: 294, column: 2, scope: !368)
!433 = distinct !DISubprogram(name: "ck_stack_push_upmc", scope: !21, file: !21, line: 54, type: !434, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!434 = !DISubroutineType(types: !435)
!435 = !{null, !269, !25}
!436 = !DILocalVariable(name: "target", arg: 1, scope: !433, file: !21, line: 54, type: !269)
!437 = !DILocation(line: 54, column: 37, scope: !433)
!438 = !DILocalVariable(name: "entry", arg: 2, scope: !433, file: !21, line: 54, type: !25)
!439 = !DILocation(line: 54, column: 68, scope: !433)
!440 = !DILocalVariable(name: "stack", scope: !433, file: !21, line: 56, type: !25)
!441 = !DILocation(line: 56, column: 25, scope: !433)
!442 = !DILocation(line: 58, column: 10, scope: !433)
!443 = !DILocation(line: 58, column: 8, scope: !433)
!444 = !DILocation(line: 59, column: 16, scope: !433)
!445 = !DILocation(line: 59, column: 2, scope: !433)
!446 = !DILocation(line: 59, column: 9, scope: !433)
!447 = !DILocation(line: 59, column: 14, scope: !433)
!448 = !DILocation(line: 60, column: 2, scope: !433)
!449 = !DILocation(line: 62, column: 2, scope: !433)
!450 = !DILocation(line: 62, column: 30, scope: !433)
!451 = !DILocation(line: 62, column: 38, scope: !433)
!452 = !DILocation(line: 62, column: 44, scope: !433)
!453 = !DILocation(line: 62, column: 51, scope: !433)
!454 = !DILocation(line: 62, column: 9, scope: !433)
!455 = !DILocation(line: 62, column: 66, scope: !433)
!456 = !DILocation(line: 63, column: 17, scope: !457)
!457 = distinct !DILexicalBlock(scope: !433, file: !21, line: 62, column: 76)
!458 = !DILocation(line: 63, column: 3, scope: !457)
!459 = !DILocation(line: 63, column: 10, scope: !457)
!460 = !DILocation(line: 63, column: 15, scope: !457)
!461 = !DILocation(line: 64, column: 3, scope: !457)
!462 = distinct !{!462, !449, !463, !333}
!463 = !DILocation(line: 65, column: 2, scope: !433)
!464 = !DILocation(line: 67, column: 2, scope: !433)
!465 = distinct !DISubprogram(name: "ck_epoch_unregister", scope: !6, file: !6, line: 298, type: !466, scopeLine: 299, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !116)
!466 = !DISubroutineType(types: !467)
!467 = !{null, !15}
!468 = !DILocalVariable(name: "record", arg: 1, scope: !465, file: !6, line: 298, type: !15)
!469 = !DILocation(line: 298, column: 45, scope: !465)
!470 = !DILocalVariable(name: "global", scope: !465, file: !6, line: 300, type: !27)
!471 = !DILocation(line: 300, column: 19, scope: !465)
!472 = !DILocation(line: 300, column: 28, scope: !465)
!473 = !DILocation(line: 300, column: 36, scope: !465)
!474 = !DILocalVariable(name: "i", scope: !465, file: !6, line: 301, type: !378)
!475 = !DILocation(line: 301, column: 9, scope: !465)
!476 = !DILocation(line: 303, column: 2, scope: !465)
!477 = !DILocation(line: 303, column: 10, scope: !465)
!478 = !DILocation(line: 303, column: 17, scope: !465)
!479 = !DILocation(line: 304, column: 2, scope: !465)
!480 = !DILocation(line: 304, column: 10, scope: !465)
!481 = !DILocation(line: 304, column: 16, scope: !465)
!482 = !DILocation(line: 305, column: 2, scope: !465)
!483 = !DILocation(line: 305, column: 10, scope: !465)
!484 = !DILocation(line: 305, column: 21, scope: !465)
!485 = !DILocation(line: 306, column: 2, scope: !465)
!486 = !DILocation(line: 306, column: 10, scope: !465)
!487 = !DILocation(line: 306, column: 17, scope: !465)
!488 = !DILocation(line: 307, column: 2, scope: !465)
!489 = !DILocation(line: 307, column: 10, scope: !465)
!490 = !DILocation(line: 307, column: 20, scope: !465)
!491 = !DILocation(line: 308, column: 10, scope: !465)
!492 = !DILocation(line: 308, column: 18, scope: !465)
!493 = !DILocation(line: 308, column: 2, scope: !465)
!494 = !DILocation(line: 310, column: 9, scope: !495)
!495 = distinct !DILexicalBlock(scope: !465, file: !6, line: 310, column: 2)
!496 = !DILocation(line: 310, column: 7, scope: !495)
!497 = !DILocation(line: 310, column: 14, scope: !498)
!498 = distinct !DILexicalBlock(scope: !495, file: !6, line: 310, column: 2)
!499 = !DILocation(line: 310, column: 16, scope: !498)
!500 = !DILocation(line: 310, column: 2, scope: !495)
!501 = !DILocation(line: 311, column: 18, scope: !498)
!502 = !DILocation(line: 311, column: 26, scope: !498)
!503 = !DILocation(line: 311, column: 34, scope: !498)
!504 = !DILocation(line: 311, column: 3, scope: !498)
!505 = !DILocation(line: 310, column: 36, scope: !498)
!506 = !DILocation(line: 310, column: 2, scope: !498)
!507 = distinct !{!507, !500, !508, !333}
!508 = !DILocation(line: 311, column: 36, scope: !495)
!509 = !DILocation(line: 313, column: 2, scope: !465)
!510 = !DILocation(line: 314, column: 2, scope: !465)
!511 = !DILocation(line: 315, column: 2, scope: !465)
!512 = !DILocation(line: 316, column: 18, scope: !465)
!513 = !DILocation(line: 316, column: 26, scope: !465)
!514 = !DILocation(line: 316, column: 2, scope: !465)
!515 = !DILocation(line: 317, column: 2, scope: !465)
!516 = distinct !DISubprogram(name: "ck_pr_inc_uint", scope: !344, file: !344, line: 225, type: !354, scopeLine: 225, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!517 = !DILocalVariable(name: "target", arg: 1, scope: !516, file: !344, line: 225, type: !14)
!518 = !DILocation(line: 225, column: 1, scope: !516)
!519 = !DILocalVariable(name: "previous", scope: !516, file: !344, line: 225, type: !7)
!520 = !DILocalVariable(name: "tmp", scope: !516, file: !344, line: 225, type: !7)
!521 = !{i64 2147779794, i64 2147780383, i64 2147779956, i64 2147780028}
!522 = distinct !DISubprogram(name: "ck_epoch_reclaim", scope: !6, file: !6, line: 400, type: !466, scopeLine: 401, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !116)
!523 = !DILocalVariable(name: "record", arg: 1, scope: !522, file: !6, line: 400, type: !15)
!524 = !DILocation(line: 400, column: 42, scope: !522)
!525 = !DILocalVariable(name: "epoch", scope: !522, file: !6, line: 402, type: !7)
!526 = !DILocation(line: 402, column: 15, scope: !522)
!527 = !DILocation(line: 404, column: 13, scope: !528)
!528 = distinct !DILexicalBlock(scope: !522, file: !6, line: 404, column: 2)
!529 = !DILocation(line: 404, column: 7, scope: !528)
!530 = !DILocation(line: 404, column: 18, scope: !531)
!531 = distinct !DILexicalBlock(scope: !528, file: !6, line: 404, column: 2)
!532 = !DILocation(line: 404, column: 24, scope: !531)
!533 = !DILocation(line: 404, column: 2, scope: !528)
!534 = !DILocation(line: 405, column: 21, scope: !531)
!535 = !DILocation(line: 405, column: 29, scope: !531)
!536 = !DILocation(line: 405, column: 3, scope: !531)
!537 = !DILocation(line: 404, column: 48, scope: !531)
!538 = !DILocation(line: 404, column: 2, scope: !531)
!539 = distinct !{!539, !533, !540, !333}
!540 = !DILocation(line: 405, column: 40, scope: !528)
!541 = !DILocation(line: 407, column: 2, scope: !522)
!542 = distinct !DISubprogram(name: "ck_epoch_dispatch", scope: !6, file: !6, line: 360, type: !543, scopeLine: 361, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!543 = !DISubroutineType(types: !544)
!544 = !{!7, !15, !7, !545}
!545 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!546 = !DILocalVariable(name: "record", arg: 1, scope: !542, file: !6, line: 360, type: !15)
!547 = !DILocation(line: 360, column: 43, scope: !542)
!548 = !DILocalVariable(name: "e", arg: 2, scope: !542, file: !6, line: 360, type: !7)
!549 = !DILocation(line: 360, column: 64, scope: !542)
!550 = !DILocalVariable(name: "deferred", arg: 3, scope: !542, file: !6, line: 360, type: !545)
!551 = !DILocation(line: 360, column: 79, scope: !542)
!552 = !DILocalVariable(name: "epoch", scope: !542, file: !6, line: 362, type: !7)
!553 = !DILocation(line: 362, column: 15, scope: !542)
!554 = !DILocation(line: 362, column: 23, scope: !542)
!555 = !DILocation(line: 362, column: 25, scope: !542)
!556 = !DILocalVariable(name: "head", scope: !542, file: !6, line: 363, type: !291)
!557 = !DILocation(line: 363, column: 20, scope: !542)
!558 = !DILocalVariable(name: "next", scope: !542, file: !6, line: 363, type: !291)
!559 = !DILocation(line: 363, column: 27, scope: !542)
!560 = !DILocalVariable(name: "cursor", scope: !542, file: !6, line: 363, type: !291)
!561 = !DILocation(line: 363, column: 34, scope: !542)
!562 = !DILocalVariable(name: "n_pending", scope: !542, file: !6, line: 364, type: !7)
!563 = !DILocation(line: 364, column: 15, scope: !542)
!564 = !DILocalVariable(name: "n_peak", scope: !542, file: !6, line: 364, type: !7)
!565 = !DILocation(line: 364, column: 26, scope: !542)
!566 = !DILocalVariable(name: "i", scope: !542, file: !6, line: 365, type: !7)
!567 = !DILocation(line: 365, column: 15, scope: !542)
!568 = !DILocation(line: 367, column: 34, scope: !542)
!569 = !DILocation(line: 367, column: 42, scope: !542)
!570 = !DILocation(line: 367, column: 50, scope: !542)
!571 = !DILocation(line: 367, column: 9, scope: !542)
!572 = !DILocation(line: 367, column: 7, scope: !542)
!573 = !DILocation(line: 368, column: 16, scope: !574)
!574 = distinct !DILexicalBlock(scope: !542, file: !6, line: 368, column: 2)
!575 = !DILocation(line: 368, column: 14, scope: !574)
!576 = !DILocation(line: 368, column: 7, scope: !574)
!577 = !DILocation(line: 368, column: 22, scope: !578)
!578 = distinct !DILexicalBlock(scope: !574, file: !6, line: 368, column: 2)
!579 = !DILocation(line: 368, column: 29, scope: !578)
!580 = !DILocation(line: 368, column: 2, scope: !574)
!581 = !DILocalVariable(name: "entry", scope: !582, file: !6, line: 369, type: !66)
!582 = distinct !DILexicalBlock(scope: !578, file: !6, line: 368, column: 53)
!583 = !DILocation(line: 369, column: 26, scope: !582)
!584 = !DILocation(line: 370, column: 32, scope: !582)
!585 = !DILocation(line: 370, column: 7, scope: !582)
!586 = !DILocation(line: 372, column: 10, scope: !582)
!587 = !DILocation(line: 372, column: 8, scope: !582)
!588 = !DILocation(line: 373, column: 7, scope: !589)
!589 = distinct !DILexicalBlock(scope: !582, file: !6, line: 373, column: 7)
!590 = !DILocation(line: 373, column: 16, scope: !589)
!591 = !DILocation(line: 373, column: 7, scope: !582)
!592 = !DILocation(line: 374, column: 23, scope: !589)
!593 = !DILocation(line: 374, column: 34, scope: !589)
!594 = !DILocation(line: 374, column: 41, scope: !589)
!595 = !DILocation(line: 374, column: 4, scope: !589)
!596 = !DILocation(line: 376, column: 4, scope: !589)
!597 = !DILocation(line: 376, column: 11, scope: !589)
!598 = !DILocation(line: 376, column: 20, scope: !589)
!599 = !DILocation(line: 378, column: 4, scope: !582)
!600 = !DILocation(line: 379, column: 2, scope: !582)
!601 = !DILocation(line: 368, column: 47, scope: !578)
!602 = !DILocation(line: 368, column: 45, scope: !578)
!603 = !DILocation(line: 368, column: 2, scope: !578)
!604 = distinct !{!604, !580, !605, !333}
!605 = !DILocation(line: 379, column: 2, scope: !574)
!606 = !DILocation(line: 381, column: 11, scope: !542)
!607 = !DILocation(line: 381, column: 9, scope: !542)
!608 = !DILocation(line: 382, column: 14, scope: !542)
!609 = !DILocation(line: 382, column: 12, scope: !542)
!610 = !DILocation(line: 385, column: 6, scope: !611)
!611 = distinct !DILexicalBlock(scope: !542, file: !6, line: 385, column: 6)
!612 = !DILocation(line: 385, column: 18, scope: !611)
!613 = !DILocation(line: 385, column: 16, scope: !611)
!614 = !DILocation(line: 385, column: 6, scope: !542)
!615 = !DILocation(line: 386, column: 3, scope: !611)
!616 = !DILocation(line: 388, column: 6, scope: !617)
!617 = distinct !DILexicalBlock(scope: !542, file: !6, line: 388, column: 6)
!618 = !DILocation(line: 388, column: 8, scope: !617)
!619 = !DILocation(line: 388, column: 6, scope: !542)
!620 = !DILocation(line: 389, column: 19, scope: !621)
!621 = distinct !DILexicalBlock(scope: !617, file: !6, line: 388, column: 13)
!622 = !DILocation(line: 389, column: 27, scope: !621)
!623 = !DILocation(line: 389, column: 39, scope: !621)
!624 = !DILocation(line: 389, column: 3, scope: !621)
!625 = !DILocation(line: 390, column: 19, scope: !621)
!626 = !DILocation(line: 390, column: 27, scope: !621)
!627 = !DILocation(line: 390, column: 38, scope: !621)
!628 = !DILocation(line: 390, column: 3, scope: !621)
!629 = !DILocation(line: 391, column: 2, scope: !621)
!630 = !DILocation(line: 393, column: 9, scope: !542)
!631 = !DILocation(line: 393, column: 2, scope: !542)
!632 = distinct !DISubprogram(name: "ck_epoch_synchronize_wait", scope: !6, file: !6, line: 425, type: !633, scopeLine: 427, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !116)
!633 = !DISubroutineType(types: !634)
!634 = !{null, !27, !635, !13}
!635 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !636, size: 64)
!636 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_epoch_wait_cb_t", file: !17, line: 234, baseType: !637)
!637 = !DISubroutineType(types: !638)
!638 = !{null, !639, !77, !13}
!639 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 64)
!640 = !DILocalVariable(name: "global", arg: 1, scope: !632, file: !6, line: 425, type: !27)
!641 = !DILocation(line: 425, column: 44, scope: !632)
!642 = !DILocalVariable(name: "cb", arg: 2, scope: !632, file: !6, line: 426, type: !635)
!643 = !DILocation(line: 426, column: 25, scope: !632)
!644 = !DILocalVariable(name: "ct", arg: 3, scope: !632, file: !6, line: 426, type: !13)
!645 = !DILocation(line: 426, column: 35, scope: !632)
!646 = !DILocalVariable(name: "cr", scope: !632, file: !6, line: 428, type: !15)
!647 = !DILocation(line: 428, column: 26, scope: !632)
!648 = !DILocalVariable(name: "delta", scope: !632, file: !6, line: 429, type: !7)
!649 = !DILocation(line: 429, column: 15, scope: !632)
!650 = !DILocalVariable(name: "epoch", scope: !632, file: !6, line: 429, type: !7)
!651 = !DILocation(line: 429, column: 22, scope: !632)
!652 = !DILocalVariable(name: "goal", scope: !632, file: !6, line: 429, type: !7)
!653 = !DILocation(line: 429, column: 29, scope: !632)
!654 = !DILocalVariable(name: "i", scope: !632, file: !6, line: 429, type: !7)
!655 = !DILocation(line: 429, column: 35, scope: !632)
!656 = !DILocalVariable(name: "active", scope: !632, file: !6, line: 430, type: !111)
!657 = !DILocation(line: 430, column: 7, scope: !632)
!658 = !DILocation(line: 432, column: 2, scope: !632)
!659 = !DILocation(line: 443, column: 18, scope: !632)
!660 = !DILocation(line: 443, column: 16, scope: !632)
!661 = !DILocation(line: 443, column: 8, scope: !632)
!662 = !DILocation(line: 444, column: 9, scope: !632)
!663 = !DILocation(line: 444, column: 15, scope: !632)
!664 = !DILocation(line: 444, column: 7, scope: !632)
!665 = !DILocation(line: 446, column: 9, scope: !666)
!666 = distinct !DILexicalBlock(scope: !632, file: !6, line: 446, column: 2)
!667 = !DILocation(line: 446, column: 17, scope: !666)
!668 = !DILocation(line: 446, column: 7, scope: !666)
!669 = !DILocation(line: 446, column: 25, scope: !670)
!670 = distinct !DILexicalBlock(scope: !666, file: !6, line: 446, column: 2)
!671 = !DILocation(line: 446, column: 27, scope: !670)
!672 = !DILocation(line: 446, column: 2, scope: !666)
!673 = !DILocalVariable(name: "r", scope: !674, file: !6, line: 447, type: !111)
!674 = distinct !DILexicalBlock(scope: !670, file: !6, line: 446, column: 65)
!675 = !DILocation(line: 447, column: 8, scope: !674)
!676 = !DILocation(line: 453, column: 3, scope: !674)
!677 = !DILocation(line: 453, column: 29, scope: !674)
!678 = !DILocation(line: 453, column: 37, scope: !674)
!679 = !DILocation(line: 453, column: 41, scope: !674)
!680 = !DILocation(line: 453, column: 15, scope: !674)
!681 = !DILocation(line: 453, column: 13, scope: !674)
!682 = !DILocation(line: 454, column: 7, scope: !674)
!683 = !DILocation(line: 454, column: 10, scope: !674)
!684 = !DILocalVariable(name: "e_d", scope: !685, file: !6, line: 455, type: !7)
!685 = distinct !DILexicalBlock(scope: !674, file: !6, line: 454, column: 19)
!686 = !DILocation(line: 455, column: 17, scope: !685)
!687 = !DILocation(line: 457, column: 4, scope: !685)
!688 = !DILocation(line: 463, column: 10, scope: !685)
!689 = !DILocation(line: 463, column: 8, scope: !685)
!690 = !DILocation(line: 464, column: 8, scope: !691)
!691 = distinct !DILexicalBlock(scope: !685, file: !6, line: 464, column: 8)
!692 = !DILocation(line: 464, column: 15, scope: !691)
!693 = !DILocation(line: 464, column: 12, scope: !691)
!694 = !DILocation(line: 464, column: 8, scope: !685)
!695 = !DILocation(line: 465, column: 17, scope: !696)
!696 = distinct !DILexicalBlock(scope: !691, file: !6, line: 464, column: 22)
!697 = !DILocation(line: 465, column: 25, scope: !696)
!698 = !DILocation(line: 465, column: 29, scope: !696)
!699 = !DILocation(line: 465, column: 33, scope: !696)
!700 = !DILocalVariable(name: "global", arg: 1, scope: !701, file: !6, line: 411, type: !27)
!701 = distinct !DISubprogram(name: "epoch_block", scope: !6, file: !6, line: 411, type: !702, scopeLine: 413, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!702 = !DISubroutineType(types: !703)
!703 = !{null, !27, !15, !635, !13}
!704 = !DILocation(line: 411, column: 30, scope: !701, inlinedAt: !705)
!705 = distinct !DILocation(line: 465, column: 5, scope: !696)
!706 = !DILocalVariable(name: "cr", arg: 2, scope: !701, file: !6, line: 411, type: !15)
!707 = !DILocation(line: 411, column: 62, scope: !701, inlinedAt: !705)
!708 = !DILocalVariable(name: "cb", arg: 3, scope: !701, file: !6, line: 412, type: !635)
!709 = !DILocation(line: 412, column: 25, scope: !701, inlinedAt: !705)
!710 = !DILocalVariable(name: "ct", arg: 4, scope: !701, file: !6, line: 412, type: !13)
!711 = !DILocation(line: 412, column: 35, scope: !701, inlinedAt: !705)
!712 = !DILocation(line: 415, column: 6, scope: !713, inlinedAt: !705)
!713 = distinct !DILexicalBlock(scope: !701, file: !6, line: 415, column: 6)
!714 = !DILocation(line: 415, column: 9, scope: !713, inlinedAt: !705)
!715 = !DILocation(line: 415, column: 6, scope: !701, inlinedAt: !705)
!716 = !DILocation(line: 416, column: 3, scope: !713, inlinedAt: !705)
!717 = !DILocation(line: 416, column: 6, scope: !713, inlinedAt: !705)
!718 = !DILocation(line: 416, column: 14, scope: !713, inlinedAt: !705)
!719 = !DILocation(line: 416, column: 18, scope: !713, inlinedAt: !705)
!720 = !DILocation(line: 466, column: 5, scope: !696)
!721 = distinct !{!721, !676, !722, !333}
!722 = !DILocation(line: 485, column: 3, scope: !674)
!723 = !DILocation(line: 473, column: 12, scope: !685)
!724 = !DILocation(line: 473, column: 10, scope: !685)
!725 = !DILocation(line: 474, column: 9, scope: !726)
!726 = distinct !DILexicalBlock(scope: !685, file: !6, line: 474, column: 8)
!727 = !DILocation(line: 474, column: 16, scope: !726)
!728 = !DILocation(line: 474, column: 14, scope: !726)
!729 = !DILocation(line: 474, column: 26, scope: !726)
!730 = !DILocation(line: 474, column: 35, scope: !726)
!731 = !DILocation(line: 474, column: 32, scope: !726)
!732 = !DILocation(line: 474, column: 23, scope: !726)
!733 = !DILocation(line: 474, column: 8, scope: !685)
!734 = !DILocation(line: 475, column: 5, scope: !726)
!735 = !DILocation(line: 477, column: 16, scope: !685)
!736 = !DILocation(line: 477, column: 24, scope: !685)
!737 = !DILocation(line: 477, column: 28, scope: !685)
!738 = !DILocation(line: 477, column: 32, scope: !685)
!739 = !DILocation(line: 411, column: 30, scope: !701, inlinedAt: !740)
!740 = distinct !DILocation(line: 477, column: 4, scope: !685)
!741 = !DILocation(line: 411, column: 62, scope: !701, inlinedAt: !740)
!742 = !DILocation(line: 412, column: 25, scope: !701, inlinedAt: !740)
!743 = !DILocation(line: 412, column: 35, scope: !701, inlinedAt: !740)
!744 = !DILocation(line: 415, column: 6, scope: !713, inlinedAt: !740)
!745 = !DILocation(line: 415, column: 9, scope: !713, inlinedAt: !740)
!746 = !DILocation(line: 415, column: 6, scope: !701, inlinedAt: !740)
!747 = !DILocation(line: 416, column: 3, scope: !713, inlinedAt: !740)
!748 = !DILocation(line: 416, column: 6, scope: !713, inlinedAt: !740)
!749 = !DILocation(line: 416, column: 14, scope: !713, inlinedAt: !740)
!750 = !DILocation(line: 416, column: 18, scope: !713, inlinedAt: !740)
!751 = !DILocation(line: 484, column: 7, scope: !685)
!752 = !DILocation(line: 491, column: 7, scope: !753)
!753 = distinct !DILexicalBlock(scope: !674, file: !6, line: 491, column: 7)
!754 = !DILocation(line: 491, column: 14, scope: !753)
!755 = !DILocation(line: 491, column: 7, scope: !674)
!756 = !DILocation(line: 492, column: 4, scope: !753)
!757 = !DILocation(line: 505, column: 29, scope: !674)
!758 = !DILocation(line: 505, column: 37, scope: !674)
!759 = !DILocation(line: 505, column: 44, scope: !674)
!760 = !DILocation(line: 505, column: 51, scope: !674)
!761 = !DILocation(line: 505, column: 57, scope: !674)
!762 = !DILocation(line: 505, column: 7, scope: !674)
!763 = !DILocation(line: 505, column: 5, scope: !674)
!764 = !DILocation(line: 509, column: 3, scope: !674)
!765 = !DILocation(line: 515, column: 11, scope: !674)
!766 = !DILocation(line: 515, column: 19, scope: !674)
!767 = !DILocation(line: 515, column: 17, scope: !674)
!768 = !DILocation(line: 515, column: 9, scope: !674)
!769 = !DILocation(line: 516, column: 2, scope: !674)
!770 = !DILocation(line: 446, column: 52, scope: !670)
!771 = !DILocation(line: 446, column: 61, scope: !670)
!772 = !DILocation(line: 446, column: 2, scope: !670)
!773 = distinct !{!773, !672, !774, !333}
!774 = !DILocation(line: 516, column: 2, scope: !666)
!775 = !DILabel(scope: !632, name: "leave", file: !6, line: 523)
!776 = !DILocation(line: 523, column: 1, scope: !632)
!777 = !DILocation(line: 524, column: 2, scope: !632)
!778 = !DILocation(line: 525, column: 2, scope: !632)
!779 = distinct !DISubprogram(name: "ck_pr_fence_memory", scope: !246, file: !246, line: 118, type: !247, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!780 = !DILocation(line: 118, column: 1, scope: !779)
!781 = distinct !DISubprogram(name: "ck_epoch_scan", scope: !6, file: !6, line: 321, type: !782, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!782 = !DISubroutineType(types: !783)
!783 = !{!15, !27, !15, !7, !784}
!784 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !111, size: 64)
!785 = !DILocalVariable(name: "global", arg: 1, scope: !781, file: !6, line: 321, type: !27)
!786 = !DILocation(line: 321, column: 32, scope: !781)
!787 = !DILocalVariable(name: "cr", arg: 2, scope: !781, file: !6, line: 322, type: !15)
!788 = !DILocation(line: 322, column: 29, scope: !781)
!789 = !DILocalVariable(name: "epoch", arg: 3, scope: !781, file: !6, line: 323, type: !7)
!790 = !DILocation(line: 323, column: 18, scope: !781)
!791 = !DILocalVariable(name: "af", arg: 4, scope: !781, file: !6, line: 324, type: !784)
!792 = !DILocation(line: 324, column: 11, scope: !781)
!793 = !DILocalVariable(name: "cursor", scope: !781, file: !6, line: 326, type: !291)
!794 = !DILocation(line: 326, column: 20, scope: !781)
!795 = !DILocation(line: 328, column: 6, scope: !796)
!796 = distinct !DILexicalBlock(scope: !781, file: !6, line: 328, column: 6)
!797 = !DILocation(line: 328, column: 9, scope: !796)
!798 = !DILocation(line: 328, column: 6, scope: !781)
!799 = !DILocation(line: 329, column: 12, scope: !800)
!800 = distinct !DILexicalBlock(scope: !796, file: !6, line: 328, column: 18)
!801 = !DILocation(line: 329, column: 10, scope: !800)
!802 = !DILocation(line: 330, column: 4, scope: !800)
!803 = !DILocation(line: 330, column: 7, scope: !800)
!804 = !DILocation(line: 331, column: 2, scope: !800)
!805 = !DILocation(line: 332, column: 13, scope: !806)
!806 = distinct !DILexicalBlock(scope: !796, file: !6, line: 331, column: 9)
!807 = !DILocation(line: 332, column: 17, scope: !806)
!808 = !DILocation(line: 332, column: 10, scope: !806)
!809 = !DILocation(line: 333, column: 4, scope: !806)
!810 = !DILocation(line: 333, column: 7, scope: !806)
!811 = !DILocation(line: 336, column: 2, scope: !781)
!812 = !DILocation(line: 336, column: 9, scope: !781)
!813 = !DILocation(line: 336, column: 16, scope: !781)
!814 = !DILocalVariable(name: "state", scope: !815, file: !6, line: 337, type: !7)
!815 = distinct !DILexicalBlock(scope: !781, file: !6, line: 336, column: 25)
!816 = !DILocation(line: 337, column: 16, scope: !815)
!817 = !DILocalVariable(name: "active", scope: !815, file: !6, line: 337, type: !7)
!818 = !DILocation(line: 337, column: 23, scope: !815)
!819 = !DILocation(line: 339, column: 34, scope: !815)
!820 = !DILocation(line: 339, column: 8, scope: !815)
!821 = !DILocation(line: 339, column: 6, scope: !815)
!822 = !DILocation(line: 341, column: 11, scope: !815)
!823 = !DILocation(line: 341, column: 9, scope: !815)
!824 = !DILocation(line: 342, column: 7, scope: !825)
!825 = distinct !DILexicalBlock(scope: !815, file: !6, line: 342, column: 7)
!826 = !DILocation(line: 342, column: 13, scope: !825)
!827 = !DILocation(line: 342, column: 7, scope: !815)
!828 = !DILocation(line: 343, column: 13, scope: !829)
!829 = distinct !DILexicalBlock(scope: !825, file: !6, line: 342, column: 36)
!830 = !DILocation(line: 343, column: 11, scope: !829)
!831 = !DILocation(line: 344, column: 4, scope: !829)
!832 = distinct !{!832, !811, !833, !333}
!833 = !DILocation(line: 354, column: 2, scope: !781)
!834 = !DILocation(line: 347, column: 12, scope: !815)
!835 = !DILocation(line: 347, column: 10, scope: !815)
!836 = !DILocation(line: 348, column: 10, scope: !815)
!837 = !DILocation(line: 348, column: 4, scope: !815)
!838 = !DILocation(line: 348, column: 7, scope: !815)
!839 = !DILocation(line: 350, column: 7, scope: !840)
!840 = distinct !DILexicalBlock(scope: !815, file: !6, line: 350, column: 7)
!841 = !DILocation(line: 350, column: 14, scope: !840)
!842 = !DILocation(line: 350, column: 19, scope: !840)
!843 = !DILocation(line: 350, column: 22, scope: !840)
!844 = !DILocation(line: 350, column: 53, scope: !840)
!845 = !DILocation(line: 350, column: 50, scope: !840)
!846 = !DILocation(line: 350, column: 7, scope: !815)
!847 = !DILocation(line: 351, column: 11, scope: !840)
!848 = !DILocation(line: 351, column: 4, scope: !840)
!849 = !DILocation(line: 353, column: 12, scope: !815)
!850 = !DILocation(line: 353, column: 10, scope: !815)
!851 = !DILocation(line: 356, column: 2, scope: !781)
!852 = !DILocation(line: 357, column: 1, scope: !781)
!853 = distinct !DISubprogram(name: "ck_pr_stall", scope: !169, file: !169, line: 50, type: !247, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!854 = !DILocation(line: 53, column: 2, scope: !853)
!855 = !{i64 223492}
!856 = !DILocation(line: 54, column: 2, scope: !853)
!857 = distinct !DISubprogram(name: "ck_pr_cas_uint_value", scope: !344, file: !344, line: 152, type: !858, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!858 = !DISubroutineType(types: !859)
!859 = !{!111, !14, !7, !7, !14}
!860 = !DILocalVariable(name: "target", arg: 1, scope: !857, file: !344, line: 152, type: !14)
!861 = !DILocation(line: 152, column: 1, scope: !857)
!862 = !DILocalVariable(name: "compare", arg: 2, scope: !857, file: !344, line: 152, type: !7)
!863 = !DILocalVariable(name: "set", arg: 3, scope: !857, file: !344, line: 152, type: !7)
!864 = !DILocalVariable(name: "value", arg: 4, scope: !857, file: !344, line: 152, type: !14)
!865 = !DILocalVariable(name: "previous", scope: !857, file: !344, line: 152, type: !7)
!866 = !DILocalVariable(name: "tmp", scope: !857, file: !344, line: 152, type: !7)
!867 = !{i64 2147750756, i64 2147750806, i64 2147750873, i64 2147750939, i64 2147750992, i64 2147751064, i64 2147751122}
!868 = distinct !DISubprogram(name: "ck_pr_fence_atomic_load", scope: !246, file: !246, line: 110, type: !247, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!869 = !DILocation(line: 110, column: 1, scope: !868)
!870 = distinct !DISubprogram(name: "ck_epoch_synchronize", scope: !6, file: !6, line: 529, type: !466, scopeLine: 530, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !116)
!871 = !DILocalVariable(name: "record", arg: 1, scope: !870, file: !6, line: 529, type: !15)
!872 = !DILocation(line: 529, column: 46, scope: !870)
!873 = !DILocation(line: 532, column: 28, scope: !870)
!874 = !DILocation(line: 532, column: 36, scope: !870)
!875 = !DILocation(line: 532, column: 2, scope: !870)
!876 = !DILocation(line: 533, column: 2, scope: !870)
!877 = distinct !DISubprogram(name: "ck_epoch_barrier", scope: !6, file: !6, line: 537, type: !466, scopeLine: 538, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !116)
!878 = !DILocalVariable(name: "record", arg: 1, scope: !877, file: !6, line: 537, type: !15)
!879 = !DILocation(line: 537, column: 42, scope: !877)
!880 = !DILocation(line: 540, column: 23, scope: !877)
!881 = !DILocation(line: 540, column: 2, scope: !877)
!882 = !DILocation(line: 541, column: 19, scope: !877)
!883 = !DILocation(line: 541, column: 2, scope: !877)
!884 = !DILocation(line: 542, column: 2, scope: !877)
!885 = distinct !DISubprogram(name: "ck_epoch_barrier_wait", scope: !6, file: !6, line: 546, type: !886, scopeLine: 548, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !116)
!886 = !DISubroutineType(types: !887)
!887 = !{null, !15, !635, !13}
!888 = !DILocalVariable(name: "record", arg: 1, scope: !885, file: !6, line: 546, type: !15)
!889 = !DILocation(line: 546, column: 47, scope: !885)
!890 = !DILocalVariable(name: "cb", arg: 2, scope: !885, file: !6, line: 546, type: !635)
!891 = !DILocation(line: 546, column: 75, scope: !885)
!892 = !DILocalVariable(name: "ct", arg: 3, scope: !885, file: !6, line: 547, type: !13)
!893 = !DILocation(line: 547, column: 11, scope: !885)
!894 = !DILocation(line: 550, column: 28, scope: !885)
!895 = !DILocation(line: 550, column: 36, scope: !885)
!896 = !DILocation(line: 550, column: 44, scope: !885)
!897 = !DILocation(line: 550, column: 48, scope: !885)
!898 = !DILocation(line: 550, column: 2, scope: !885)
!899 = !DILocation(line: 551, column: 19, scope: !885)
!900 = !DILocation(line: 551, column: 2, scope: !885)
!901 = !DILocation(line: 552, column: 2, scope: !885)
!902 = distinct !DISubprogram(name: "ck_epoch_poll_deferred", scope: !6, file: !6, line: 566, type: !903, scopeLine: 567, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !116)
!903 = !DISubroutineType(types: !904)
!904 = !{!111, !15, !545}
!905 = !DILocalVariable(name: "record", arg: 1, scope: !902, file: !6, line: 566, type: !15)
!906 = !DILocation(line: 566, column: 48, scope: !902)
!907 = !DILocalVariable(name: "deferred", arg: 2, scope: !902, file: !6, line: 566, type: !545)
!908 = !DILocation(line: 566, column: 68, scope: !902)
!909 = !DILocalVariable(name: "active", scope: !902, file: !6, line: 568, type: !111)
!910 = !DILocation(line: 568, column: 7, scope: !902)
!911 = !DILocalVariable(name: "epoch", scope: !902, file: !6, line: 569, type: !7)
!912 = !DILocation(line: 569, column: 15, scope: !902)
!913 = !DILocalVariable(name: "cr", scope: !902, file: !6, line: 570, type: !15)
!914 = !DILocation(line: 570, column: 26, scope: !902)
!915 = !DILocalVariable(name: "global", scope: !902, file: !6, line: 571, type: !27)
!916 = !DILocation(line: 571, column: 19, scope: !902)
!917 = !DILocation(line: 571, column: 28, scope: !902)
!918 = !DILocation(line: 571, column: 36, scope: !902)
!919 = !DILocalVariable(name: "n_dispatch", scope: !902, file: !6, line: 572, type: !7)
!920 = !DILocation(line: 572, column: 15, scope: !902)
!921 = !DILocation(line: 574, column: 10, scope: !902)
!922 = !DILocation(line: 574, column: 8, scope: !902)
!923 = !DILocation(line: 577, column: 2, scope: !902)
!924 = !DILocation(line: 589, column: 33, scope: !902)
!925 = !DILocation(line: 589, column: 41, scope: !902)
!926 = !DILocation(line: 589, column: 47, scope: !902)
!927 = !DILocation(line: 589, column: 52, scope: !902)
!928 = !DILocation(line: 589, column: 15, scope: !902)
!929 = !DILocation(line: 589, column: 13, scope: !902)
!930 = !DILocation(line: 591, column: 21, scope: !902)
!931 = !DILocation(line: 591, column: 29, scope: !902)
!932 = !DILocation(line: 591, column: 33, scope: !902)
!933 = !DILocation(line: 591, column: 7, scope: !902)
!934 = !DILocation(line: 591, column: 5, scope: !902)
!935 = !DILocation(line: 592, column: 6, scope: !936)
!936 = distinct !DILexicalBlock(scope: !902, file: !6, line: 592, column: 6)
!937 = !DILocation(line: 592, column: 9, scope: !936)
!938 = !DILocation(line: 592, column: 6, scope: !902)
!939 = !DILocation(line: 593, column: 11, scope: !936)
!940 = !DILocation(line: 593, column: 22, scope: !936)
!941 = !DILocation(line: 593, column: 3, scope: !936)
!942 = !DILocation(line: 596, column: 6, scope: !943)
!943 = distinct !DILexicalBlock(scope: !902, file: !6, line: 596, column: 6)
!944 = !DILocation(line: 596, column: 13, scope: !943)
!945 = !DILocation(line: 596, column: 6, scope: !902)
!946 = !DILocation(line: 597, column: 19, scope: !947)
!947 = distinct !DILexicalBlock(scope: !943, file: !6, line: 596, column: 23)
!948 = !DILocation(line: 597, column: 3, scope: !947)
!949 = !DILocation(line: 597, column: 11, scope: !947)
!950 = !DILocation(line: 597, column: 17, scope: !947)
!951 = !DILocation(line: 598, column: 14, scope: !952)
!952 = distinct !DILexicalBlock(scope: !947, file: !6, line: 598, column: 3)
!953 = !DILocation(line: 598, column: 8, scope: !952)
!954 = !DILocation(line: 598, column: 19, scope: !955)
!955 = distinct !DILexicalBlock(scope: !952, file: !6, line: 598, column: 3)
!956 = !DILocation(line: 598, column: 25, scope: !955)
!957 = !DILocation(line: 598, column: 3, scope: !952)
!958 = !DILocation(line: 599, column: 22, scope: !955)
!959 = !DILocation(line: 599, column: 30, scope: !955)
!960 = !DILocation(line: 599, column: 37, scope: !955)
!961 = !DILocation(line: 599, column: 4, scope: !955)
!962 = !DILocation(line: 598, column: 49, scope: !955)
!963 = !DILocation(line: 598, column: 3, scope: !955)
!964 = distinct !{!964, !957, !965, !333}
!965 = !DILocation(line: 599, column: 45, scope: !952)
!966 = !DILocation(line: 601, column: 3, scope: !947)
!967 = !DILocation(line: 612, column: 24, scope: !902)
!968 = !DILocation(line: 612, column: 32, scope: !902)
!969 = !DILocation(line: 612, column: 39, scope: !902)
!970 = !DILocation(line: 612, column: 46, scope: !902)
!971 = !DILocation(line: 612, column: 52, scope: !902)
!972 = !DILocation(line: 612, column: 8, scope: !902)
!973 = !DILocation(line: 614, column: 20, scope: !902)
!974 = !DILocation(line: 614, column: 28, scope: !902)
!975 = !DILocation(line: 614, column: 34, scope: !902)
!976 = !DILocation(line: 614, column: 39, scope: !902)
!977 = !DILocation(line: 614, column: 2, scope: !902)
!978 = !DILocation(line: 615, column: 2, scope: !902)
!979 = !DILocation(line: 616, column: 1, scope: !902)
!980 = distinct !DISubprogram(name: "ck_pr_cas_uint", scope: !344, file: !344, line: 152, type: !981, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!981 = !DISubroutineType(types: !982)
!982 = !{!111, !14, !7, !7}
!983 = !DILocalVariable(name: "target", arg: 1, scope: !980, file: !344, line: 152, type: !14)
!984 = !DILocation(line: 152, column: 1, scope: !980)
!985 = !DILocalVariable(name: "compare", arg: 2, scope: !980, file: !344, line: 152, type: !7)
!986 = !DILocalVariable(name: "set", arg: 3, scope: !980, file: !344, line: 152, type: !7)
!987 = !DILocalVariable(name: "previous", scope: !980, file: !344, line: 152, type: !7)
!988 = !DILocalVariable(name: "tmp", scope: !980, file: !344, line: 152, type: !7)
!989 = !{i64 2147751762, i64 2147751877, i64 2147751943, i64 2147751996, i64 2147752068, i64 2147752126}
!990 = distinct !DISubprogram(name: "ck_epoch_poll", scope: !6, file: !6, line: 619, type: !991, scopeLine: 620, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !116)
!991 = !DISubroutineType(types: !992)
!992 = !{!111, !15}
!993 = !DILocalVariable(name: "record", arg: 1, scope: !990, file: !6, line: 619, type: !15)
!994 = !DILocation(line: 619, column: 39, scope: !990)
!995 = !DILocation(line: 622, column: 32, scope: !990)
!996 = !DILocation(line: 622, column: 9, scope: !990)
!997 = !DILocation(line: 622, column: 2, scope: !990)
!998 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 33, type: !999, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !116)
!999 = !DISubroutineType(types: !1000)
!1000 = !{!12, !12, !1001}
!1001 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!1002 = !DILocalVariable(name: "argc", arg: 1, scope: !998, file: !3, line: 33, type: !12)
!1003 = !DILocation(line: 33, column: 14, scope: !998)
!1004 = !DILocalVariable(name: "argv", arg: 2, scope: !998, file: !3, line: 33, type: !1001)
!1005 = !DILocation(line: 33, column: 26, scope: !998)
!1006 = !DILocalVariable(name: "threads", scope: !998, file: !3, line: 35, type: !1007)
!1007 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1008, size: 256, elements: !60)
!1008 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !1009, line: 27, baseType: !380)
!1009 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!1010 = !DILocation(line: 35, column: 12, scope: !998)
!1011 = !DILocation(line: 37, column: 2, scope: !998)
!1012 = !DILocalVariable(name: "i", scope: !1013, file: !3, line: 39, type: !12)
!1013 = distinct !DILexicalBlock(scope: !998, file: !3, line: 39, column: 2)
!1014 = !DILocation(line: 39, column: 11, scope: !1013)
!1015 = !DILocation(line: 39, column: 7, scope: !1013)
!1016 = !DILocation(line: 39, column: 18, scope: !1017)
!1017 = distinct !DILexicalBlock(scope: !1013, file: !3, line: 39, column: 2)
!1018 = !DILocation(line: 39, column: 20, scope: !1017)
!1019 = !DILocation(line: 39, column: 2, scope: !1013)
!1020 = !DILocation(line: 41, column: 44, scope: !1021)
!1021 = distinct !DILexicalBlock(scope: !1017, file: !3, line: 40, column: 2)
!1022 = !DILocation(line: 41, column: 36, scope: !1021)
!1023 = !DILocation(line: 41, column: 3, scope: !1021)
!1024 = !DILocation(line: 42, column: 27, scope: !1021)
!1025 = !DILocation(line: 42, column: 19, scope: !1021)
!1026 = !DILocation(line: 42, column: 54, scope: !1021)
!1027 = !DILocation(line: 42, column: 46, scope: !1021)
!1028 = !DILocation(line: 42, column: 3, scope: !1021)
!1029 = !DILocation(line: 43, column: 2, scope: !1021)
!1030 = !DILocation(line: 39, column: 33, scope: !1017)
!1031 = !DILocation(line: 39, column: 2, scope: !1017)
!1032 = distinct !{!1032, !1019, !1033, !333}
!1033 = !DILocation(line: 43, column: 2, scope: !1013)
!1034 = !DILocalVariable(name: "i", scope: !1035, file: !3, line: 45, type: !12)
!1035 = distinct !DILexicalBlock(scope: !998, file: !3, line: 45, column: 2)
!1036 = !DILocation(line: 45, column: 11, scope: !1035)
!1037 = !DILocation(line: 45, column: 7, scope: !1035)
!1038 = !DILocation(line: 45, column: 18, scope: !1039)
!1039 = distinct !DILexicalBlock(scope: !1035, file: !3, line: 45, column: 2)
!1040 = !DILocation(line: 45, column: 20, scope: !1039)
!1041 = !DILocation(line: 45, column: 2, scope: !1035)
!1042 = !DILocation(line: 46, column: 24, scope: !1039)
!1043 = !DILocation(line: 46, column: 16, scope: !1039)
!1044 = !DILocation(line: 46, column: 3, scope: !1039)
!1045 = !DILocation(line: 45, column: 33, scope: !1039)
!1046 = !DILocation(line: 45, column: 2, scope: !1039)
!1047 = distinct !{!1047, !1041, !1048, !333}
!1048 = !DILocation(line: 46, column: 32, scope: !1035)
!1049 = !DILocation(line: 48, column: 2, scope: !998)
!1050 = distinct !DISubprogram(name: "thread", scope: !3, file: !3, line: 12, type: !1051, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!1051 = !DISubroutineType(types: !1052)
!1052 = !{!13, !13}
!1053 = !DILocalVariable(name: "arg", arg: 1, scope: !1050, file: !3, line: 12, type: !13)
!1054 = !DILocation(line: 12, column: 27, scope: !1050)
!1055 = !DILocalVariable(name: "record", scope: !1050, file: !3, line: 14, type: !77)
!1056 = !DILocation(line: 14, column: 21, scope: !1050)
!1057 = !DILocation(line: 14, column: 51, scope: !1050)
!1058 = !DILocation(line: 18, column: 17, scope: !1050)
!1059 = !DILocalVariable(name: "record", arg: 1, scope: !1060, file: !17, line: 126, type: !77)
!1060 = distinct !DISubprogram(name: "ck_epoch_begin", scope: !17, file: !17, line: 126, type: !1061, scopeLine: 127, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!1061 = !DISubroutineType(types: !1062)
!1062 = !{null, !77, !1063}
!1063 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1064, size: 64)
!1064 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_epoch_section_t", file: !17, line: 72, baseType: !113)
!1065 = !DILocation(line: 126, column: 35, scope: !1060, inlinedAt: !1066)
!1066 = distinct !DILocation(line: 18, column: 2, scope: !1050)
!1067 = !DILocalVariable(name: "section", arg: 2, scope: !1060, file: !17, line: 126, type: !1063)
!1068 = !DILocation(line: 126, column: 63, scope: !1060, inlinedAt: !1066)
!1069 = !DILocalVariable(name: "epoch", scope: !1060, file: !17, line: 128, type: !27)
!1070 = !DILocation(line: 128, column: 19, scope: !1060, inlinedAt: !1066)
!1071 = !DILocation(line: 128, column: 27, scope: !1060, inlinedAt: !1066)
!1072 = !DILocation(line: 128, column: 35, scope: !1060, inlinedAt: !1066)
!1073 = !DILocation(line: 134, column: 6, scope: !1074, inlinedAt: !1066)
!1074 = distinct !DILexicalBlock(scope: !1060, file: !17, line: 134, column: 6)
!1075 = !DILocation(line: 134, column: 14, scope: !1074, inlinedAt: !1066)
!1076 = !DILocation(line: 134, column: 21, scope: !1074, inlinedAt: !1066)
!1077 = !DILocation(line: 134, column: 6, scope: !1060, inlinedAt: !1066)
!1078 = !DILocalVariable(name: "g_epoch", scope: !1079, file: !17, line: 135, type: !7)
!1079 = distinct !DILexicalBlock(scope: !1074, file: !17, line: 134, column: 27)
!1080 = !DILocation(line: 135, column: 16, scope: !1079, inlinedAt: !1066)
!1081 = !DILocation(line: 146, column: 3, scope: !1079, inlinedAt: !1066)
!1082 = !DILocation(line: 147, column: 3, scope: !1079, inlinedAt: !1066)
!1083 = !DILocation(line: 157, column: 13, scope: !1079, inlinedAt: !1066)
!1084 = !DILocation(line: 157, column: 11, scope: !1079, inlinedAt: !1066)
!1085 = !DILocation(line: 158, column: 3, scope: !1079, inlinedAt: !1066)
!1086 = !DILocation(line: 159, column: 2, scope: !1079, inlinedAt: !1066)
!1087 = !DILocation(line: 160, column: 3, scope: !1088, inlinedAt: !1066)
!1088 = distinct !DILexicalBlock(scope: !1074, file: !17, line: 159, column: 9)
!1089 = !DILocation(line: 163, column: 6, scope: !1090, inlinedAt: !1066)
!1090 = distinct !DILexicalBlock(scope: !1060, file: !17, line: 163, column: 6)
!1091 = !DILocation(line: 163, column: 14, scope: !1090, inlinedAt: !1066)
!1092 = !DILocation(line: 163, column: 6, scope: !1060, inlinedAt: !1066)
!1093 = !DILocation(line: 164, column: 20, scope: !1090, inlinedAt: !1066)
!1094 = !DILocation(line: 164, column: 28, scope: !1090, inlinedAt: !1066)
!1095 = !DILocation(line: 164, column: 3, scope: !1090, inlinedAt: !1066)
!1096 = !DILocalVariable(name: "global_epoch", scope: !1050, file: !3, line: 19, type: !12)
!1097 = !DILocation(line: 19, column: 6, scope: !1050)
!1098 = !DILocation(line: 19, column: 21, scope: !1050)
!1099 = !DILocalVariable(name: "local_epoch", scope: !1050, file: !3, line: 20, type: !12)
!1100 = !DILocation(line: 20, column: 6, scope: !1050)
!1101 = !DILocation(line: 20, column: 20, scope: !1050)
!1102 = !DILocation(line: 21, column: 15, scope: !1050)
!1103 = !DILocalVariable(name: "record", arg: 1, scope: !1104, file: !17, line: 174, type: !77)
!1104 = distinct !DISubprogram(name: "ck_epoch_end", scope: !17, file: !17, line: 174, type: !1105, scopeLine: 175, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!1105 = !DISubroutineType(types: !1106)
!1106 = !{!111, !77, !1063}
!1107 = !DILocation(line: 174, column: 33, scope: !1104, inlinedAt: !1108)
!1108 = distinct !DILocation(line: 21, column: 2, scope: !1050)
!1109 = !DILocalVariable(name: "section", arg: 2, scope: !1104, file: !17, line: 174, type: !1063)
!1110 = !DILocation(line: 174, column: 61, scope: !1104, inlinedAt: !1108)
!1111 = !DILocation(line: 177, column: 2, scope: !1104, inlinedAt: !1108)
!1112 = !DILocation(line: 178, column: 2, scope: !1104, inlinedAt: !1108)
!1113 = !DILocation(line: 180, column: 6, scope: !1114, inlinedAt: !1108)
!1114 = distinct !DILexicalBlock(scope: !1104, file: !17, line: 180, column: 6)
!1115 = !DILocation(line: 180, column: 14, scope: !1114, inlinedAt: !1108)
!1116 = !DILocation(line: 180, column: 6, scope: !1104, inlinedAt: !1108)
!1117 = !DILocation(line: 181, column: 27, scope: !1114, inlinedAt: !1108)
!1118 = !DILocation(line: 181, column: 35, scope: !1114, inlinedAt: !1108)
!1119 = !DILocation(line: 181, column: 10, scope: !1114, inlinedAt: !1108)
!1120 = !DILocation(line: 181, column: 3, scope: !1114, inlinedAt: !1108)
!1121 = !DILocation(line: 183, column: 9, scope: !1104, inlinedAt: !1108)
!1122 = !DILocation(line: 183, column: 17, scope: !1104, inlinedAt: !1108)
!1123 = !DILocation(line: 183, column: 24, scope: !1104, inlinedAt: !1108)
!1124 = !DILocation(line: 183, column: 2, scope: !1104, inlinedAt: !1108)
!1125 = !DILocation(line: 184, column: 1, scope: !1104, inlinedAt: !1108)
!1126 = !DILocation(line: 24, column: 2, scope: !1127)
!1127 = distinct !DILexicalBlock(scope: !1128, file: !3, line: 24, column: 2)
!1128 = distinct !DILexicalBlock(scope: !1050, file: !3, line: 24, column: 2)
!1129 = !DILocation(line: 24, column: 2, scope: !1128)
!1130 = !DILocation(line: 26, column: 16, scope: !1050)
!1131 = !DILocation(line: 26, column: 2, scope: !1050)
!1132 = !DILocation(line: 28, column: 2, scope: !1050)
!1133 = distinct !DISubprogram(name: "ck_pr_fence_strict_acqrel", scope: !169, file: !169, line: 80, type: !247, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!1134 = !DILocation(line: 80, column: 1, scope: !1133)
!1135 = !{i64 2147719535}
!1136 = distinct !DISubprogram(name: "ck_pr_fence_strict_store", scope: !169, file: !169, line: 73, type: !247, scopeLine: 73, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!1137 = !DILocation(line: 73, column: 1, scope: !1136)
!1138 = !{i64 2147717701}
!1139 = distinct !DISubprogram(name: "ck_pr_fence_strict_load", scope: !169, file: !169, line: 75, type: !247, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!1140 = !DILocation(line: 75, column: 1, scope: !1139)
!1141 = !{i64 2147718228}
!1142 = distinct !DISubprogram(name: "ck_pr_md_load_ptr", scope: !169, file: !169, line: 114, type: !1143, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!1143 = !DISubroutineType(types: !1144)
!1144 = !{!13, !63}
!1145 = !DILocalVariable(name: "target", arg: 1, scope: !1142, file: !169, line: 114, type: !63)
!1146 = !DILocation(line: 114, column: 1, scope: !1142)
!1147 = !DILocalVariable(name: "r", scope: !1142, file: !169, line: 114, type: !243)
!1148 = !{i64 2147720393}
!1149 = distinct !DISubprogram(name: "ck_pr_cas_ptr_value", scope: !344, file: !344, line: 144, type: !1150, scopeLine: 144, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!1150 = !DISubroutineType(types: !1151)
!1151 = !{!111, !13, !13, !13, !13}
!1152 = !DILocalVariable(name: "target", arg: 1, scope: !1149, file: !344, line: 144, type: !13)
!1153 = !DILocation(line: 144, column: 1, scope: !1149)
!1154 = !DILocalVariable(name: "compare", arg: 2, scope: !1149, file: !344, line: 144, type: !13)
!1155 = !DILocalVariable(name: "set", arg: 3, scope: !1149, file: !344, line: 144, type: !13)
!1156 = !DILocalVariable(name: "value", arg: 4, scope: !1149, file: !344, line: 144, type: !13)
!1157 = !DILocalVariable(name: "previous", scope: !1149, file: !344, line: 144, type: !13)
!1158 = !DILocalVariable(name: "tmp", scope: !1149, file: !344, line: 144, type: !13)
!1159 = !{i64 2147741814, i64 2147741864, i64 2147741931, i64 2147741997, i64 2147742050, i64 2147742122, i64 2147742180}
!1160 = distinct !DISubprogram(name: "ck_stack_batch_pop_upmc", scope: !21, file: !21, line: 151, type: !1161, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!1161 = !DISubroutineType(types: !1162)
!1162 = !{!25, !269}
!1163 = !DILocalVariable(name: "target", arg: 1, scope: !1160, file: !21, line: 151, type: !269)
!1164 = !DILocation(line: 151, column: 42, scope: !1160)
!1165 = !DILocalVariable(name: "entry", scope: !1160, file: !21, line: 153, type: !25)
!1166 = !DILocation(line: 153, column: 25, scope: !1160)
!1167 = !DILocation(line: 155, column: 25, scope: !1160)
!1168 = !DILocation(line: 155, column: 33, scope: !1160)
!1169 = !DILocation(line: 155, column: 10, scope: !1160)
!1170 = !DILocation(line: 155, column: 8, scope: !1160)
!1171 = !DILocation(line: 156, column: 2, scope: !1160)
!1172 = !DILocation(line: 157, column: 9, scope: !1160)
!1173 = !DILocation(line: 157, column: 2, scope: !1160)
!1174 = distinct !DISubprogram(name: "ck_epoch_entry_container", scope: !6, file: !6, line: 145, type: !1175, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!1175 = !DISubroutineType(types: !1176)
!1176 = !{!66, !291}
!1177 = !DILocalVariable(name: "p", arg: 1, scope: !1174, file: !6, line: 145, type: !291)
!1178 = !DILocation(line: 145, column: 1, scope: !1174)
!1179 = distinct !DISubprogram(name: "ck_stack_push_spnc", scope: !21, file: !21, line: 291, type: !434, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!1180 = !DILocalVariable(name: "target", arg: 1, scope: !1179, file: !21, line: 291, type: !269)
!1181 = !DILocation(line: 291, column: 37, scope: !1179)
!1182 = !DILocalVariable(name: "entry", arg: 2, scope: !1179, file: !21, line: 291, type: !25)
!1183 = !DILocation(line: 291, column: 68, scope: !1179)
!1184 = !DILocation(line: 294, column: 16, scope: !1179)
!1185 = !DILocation(line: 294, column: 24, scope: !1179)
!1186 = !DILocation(line: 294, column: 2, scope: !1179)
!1187 = !DILocation(line: 294, column: 9, scope: !1179)
!1188 = !DILocation(line: 294, column: 14, scope: !1179)
!1189 = !DILocation(line: 295, column: 17, scope: !1179)
!1190 = !DILocation(line: 295, column: 2, scope: !1179)
!1191 = !DILocation(line: 295, column: 10, scope: !1179)
!1192 = !DILocation(line: 295, column: 15, scope: !1179)
!1193 = !DILocation(line: 296, column: 2, scope: !1179)
!1194 = distinct !DISubprogram(name: "ck_pr_add_uint", scope: !344, file: !344, line: 273, type: !170, scopeLine: 273, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!1195 = !DILocalVariable(name: "target", arg: 1, scope: !1194, file: !344, line: 273, type: !14)
!1196 = !DILocation(line: 273, column: 1, scope: !1194)
!1197 = !DILocalVariable(name: "delta", arg: 2, scope: !1194, file: !344, line: 273, type: !7)
!1198 = !DILocalVariable(name: "previous", scope: !1194, file: !344, line: 273, type: !7)
!1199 = !DILocalVariable(name: "tmp", scope: !1194, file: !344, line: 273, type: !7)
!1200 = !{i64 2147811964, i64 2147812650, i64 2147812150, i64 2147812222}
!1201 = distinct !DISubprogram(name: "ck_pr_sub_uint", scope: !344, file: !344, line: 273, type: !170, scopeLine: 273, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!1202 = !DILocalVariable(name: "target", arg: 1, scope: !1201, file: !344, line: 273, type: !14)
!1203 = !DILocation(line: 273, column: 1, scope: !1201)
!1204 = !DILocalVariable(name: "delta", arg: 2, scope: !1201, file: !344, line: 273, type: !7)
!1205 = !DILocalVariable(name: "previous", scope: !1201, file: !344, line: 273, type: !7)
!1206 = !DILocalVariable(name: "tmp", scope: !1201, file: !344, line: 273, type: !7)
!1207 = !{i64 2147813880, i64 2147814566, i64 2147814066, i64 2147814138}
!1208 = distinct !DISubprogram(name: "ck_pr_fas_ptr", scope: !344, file: !344, line: 183, type: !1209, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !116)
!1209 = !DISubroutineType(types: !1210)
!1210 = !{!13, !13, !13}
!1211 = !DILocalVariable(name: "target", arg: 1, scope: !1208, file: !344, line: 183, type: !13)
!1212 = !DILocation(line: 183, column: 1, scope: !1208)
!1213 = !DILocalVariable(name: "v", arg: 2, scope: !1208, file: !344, line: 183, type: !13)
!1214 = !DILocalVariable(name: "previous", scope: !1208, file: !344, line: 183, type: !13)
!1215 = !DILocalVariable(name: "tmp", scope: !1208, file: !344, line: 183, type: !13)
!1216 = !{i64 2147765776, i64 2147765889, i64 2147765960}
!1217 = distinct !DISubprogram(name: "ck_pr_fence_strict_memory", scope: !169, file: !169, line: 77, type: !247, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!1218 = !DILocation(line: 77, column: 1, scope: !1217)
!1219 = !{i64 2147718754}
!1220 = distinct !DISubprogram(name: "ck_pr_fence_strict_atomic_load", scope: !169, file: !169, line: 70, type: !247, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!1221 = !DILocation(line: 70, column: 1, scope: !1220)
!1222 = !{i64 2147716892}
!1223 = distinct !DISubprogram(name: "ck_pr_fence_release", scope: !246, file: !246, line: 120, type: !247, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!1224 = !DILocation(line: 120, column: 1, scope: !1223)
!1225 = distinct !DISubprogram(name: "ck_pr_fence_strict_release", scope: !169, file: !169, line: 79, type: !247, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!1226 = !DILocation(line: 79, column: 1, scope: !1225)
!1227 = !{i64 2147719275}
