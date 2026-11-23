; ModuleID = 'benchmarks/ck/stack_empty.c'
source_filename = "benchmarks/ck/stack_empty.c"
target datalayout = "e-m:e-Fn32-i64:64-n32:64-S128-v256:256:256-v512:512:512"
target triple = "powerpc64le-unknown-linux-gnu"

%struct.ck_stack = type { ptr, ptr }
%struct.ck_stack_entry = type { ptr }

@stack = dso_local global %struct.ck_stack zeroinitializer, align 8, !dbg !0
@.str = private unnamed_addr constant [25 x i8] c"CK_STACK_ISEMPTY(&stack)\00", align 1, !dbg !20
@.str.1 = private unnamed_addr constant [28 x i8] c"benchmarks/ck/stack_empty.c\00", align 1, !dbg !26
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [15 x i8] c"int main(void)\00", align 1, !dbg !31

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @pusher_fn(ptr noundef %0) #0 !dbg !51 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !55, !DIExpression(), !56)
    #dbg_declare(ptr %3, !57, !DIExpression(), !60)
  store i32 0, ptr %3, align 4, !dbg !60
  br label %5, !dbg !61

5:                                                ; preds = %15, %1
  %6 = load i32, ptr %3, align 4, !dbg !62
  %7 = icmp slt i32 %6, 2, !dbg !64
  br i1 %7, label %8, label %18, !dbg !65

8:                                                ; preds = %5
    #dbg_declare(ptr %4, !66, !DIExpression(), !70)
  %9 = call noalias ptr @malloc(i64 noundef 8) #6, !dbg !71
  store ptr %9, ptr %4, align 8, !dbg !70
  %10 = load ptr, ptr %4, align 8, !dbg !72
  %11 = icmp ne ptr %10, null, !dbg !72
  br i1 %11, label %13, label %12, !dbg !74

12:                                               ; preds = %8
  call void @exit(i32 noundef signext 1) #7, !dbg !75
  unreachable, !dbg !75

13:                                               ; preds = %8
  %14 = load ptr, ptr %4, align 8, !dbg !77
  call void @ck_stack_push_upmc(ptr noundef @stack, ptr noundef %14), !dbg !78
  br label %15, !dbg !79

15:                                               ; preds = %13
  %16 = load i32, ptr %3, align 4, !dbg !80
  %17 = add nsw i32 %16, 1, !dbg !80
  store i32 %17, ptr %3, align 4, !dbg !80
  br label %5, !dbg !81, !llvm.loop !82

18:                                               ; preds = %5
  ret ptr null, !dbg !85
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef signext) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_stack_push_upmc(ptr noundef %0, ptr noundef %1) #0 !dbg !86 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !90, !DIExpression(), !91)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !92, !DIExpression(), !93)
    #dbg_declare(ptr %5, !94, !DIExpression(), !95)
  %6 = load ptr, ptr %3, align 8, !dbg !96
  %7 = getelementptr inbounds %struct.ck_stack, ptr %6, i32 0, i32 0, !dbg !96
  %8 = call ptr @ck_pr_md_load_ptr(ptr noundef %7), !dbg !96
  store ptr %8, ptr %5, align 8, !dbg !97
  %9 = load ptr, ptr %5, align 8, !dbg !98
  %10 = load ptr, ptr %4, align 8, !dbg !99
  %11 = getelementptr inbounds %struct.ck_stack_entry, ptr %10, i32 0, i32 0, !dbg !100
  store ptr %9, ptr %11, align 8, !dbg !101
  call void @ck_pr_fence_store(), !dbg !102
  br label %12, !dbg !103

12:                                               ; preds = %20, %2
  %13 = load ptr, ptr %3, align 8, !dbg !104
  %14 = getelementptr inbounds %struct.ck_stack, ptr %13, i32 0, i32 0, !dbg !105
  %15 = load ptr, ptr %5, align 8, !dbg !106
  %16 = load ptr, ptr %4, align 8, !dbg !107
  %17 = call zeroext i1 @ck_pr_cas_ptr_value(ptr noundef %14, ptr noundef %15, ptr noundef %16, ptr noundef %5), !dbg !108
  %18 = zext i1 %17 to i32, !dbg !108
  %19 = icmp eq i32 %18, 0, !dbg !109
  br i1 %19, label %20, label %24, !dbg !103

20:                                               ; preds = %12
  %21 = load ptr, ptr %5, align 8, !dbg !110
  %22 = load ptr, ptr %4, align 8, !dbg !112
  %23 = getelementptr inbounds %struct.ck_stack_entry, ptr %22, i32 0, i32 0, !dbg !113
  store ptr %21, ptr %23, align 8, !dbg !114
  call void @ck_pr_fence_store(), !dbg !115
  br label %12, !dbg !103, !llvm.loop !116

24:                                               ; preds = %12
  ret void, !dbg !118
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @popper_fn(ptr noundef %0) #0 !dbg !119 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !120, !DIExpression(), !121)
    #dbg_declare(ptr %3, !122, !DIExpression(), !123)
  br label %4, !dbg !124

4:                                                ; preds = %7, %1
  %5 = call ptr @ck_stack_pop_upmc(ptr noundef @stack), !dbg !125
  store ptr %5, ptr %3, align 8, !dbg !126
  %6 = icmp eq ptr %5, null, !dbg !127
  br i1 %6, label %7, label %8, !dbg !124

7:                                                ; preds = %4
  br label %4, !dbg !124, !llvm.loop !128

8:                                                ; preds = %4
  %9 = load ptr, ptr %3, align 8, !dbg !130
  call void @free(ptr noundef %9) #8, !dbg !131
  ret ptr null, !dbg !132
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_stack_pop_upmc(ptr noundef %0) #0 !dbg !133 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !136, !DIExpression(), !137)
    #dbg_declare(ptr %4, !138, !DIExpression(), !139)
    #dbg_declare(ptr %5, !140, !DIExpression(), !141)
  %6 = load ptr, ptr %3, align 8, !dbg !142
  %7 = getelementptr inbounds %struct.ck_stack, ptr %6, i32 0, i32 0, !dbg !142
  %8 = call ptr @ck_pr_md_load_ptr(ptr noundef %7), !dbg !142
  store ptr %8, ptr %4, align 8, !dbg !143
  %9 = load ptr, ptr %4, align 8, !dbg !144
  %10 = icmp eq ptr %9, null, !dbg !146
  br i1 %10, label %11, label %12, !dbg !147

11:                                               ; preds = %1
  store ptr null, ptr %2, align 8, !dbg !148
  br label %34, !dbg !148

12:                                               ; preds = %1
  call void @ck_pr_fence_load(), !dbg !149
  %13 = load ptr, ptr %4, align 8, !dbg !150
  %14 = getelementptr inbounds %struct.ck_stack_entry, ptr %13, i32 0, i32 0, !dbg !151
  %15 = load ptr, ptr %14, align 8, !dbg !151
  store ptr %15, ptr %5, align 8, !dbg !152
  br label %16, !dbg !153

16:                                               ; preds = %28, %12
  %17 = load ptr, ptr %3, align 8, !dbg !154
  %18 = getelementptr inbounds %struct.ck_stack, ptr %17, i32 0, i32 0, !dbg !155
  %19 = load ptr, ptr %4, align 8, !dbg !156
  %20 = load ptr, ptr %5, align 8, !dbg !157
  %21 = call zeroext i1 @ck_pr_cas_ptr_value(ptr noundef %18, ptr noundef %19, ptr noundef %20, ptr noundef %4), !dbg !158
  %22 = zext i1 %21 to i32, !dbg !158
  %23 = icmp eq i32 %22, 0, !dbg !159
  br i1 %23, label %24, label %32, !dbg !153

24:                                               ; preds = %16
  %25 = load ptr, ptr %4, align 8, !dbg !160
  %26 = icmp eq ptr %25, null, !dbg !163
  br i1 %26, label %27, label %28, !dbg !164

27:                                               ; preds = %24
  br label %32, !dbg !165

28:                                               ; preds = %24
  call void @ck_pr_fence_load(), !dbg !166
  %29 = load ptr, ptr %4, align 8, !dbg !167
  %30 = getelementptr inbounds %struct.ck_stack_entry, ptr %29, i32 0, i32 0, !dbg !168
  %31 = load ptr, ptr %30, align 8, !dbg !168
  store ptr %31, ptr %5, align 8, !dbg !169
  br label %16, !dbg !153, !llvm.loop !170

32:                                               ; preds = %27, %16
  %33 = load ptr, ptr %4, align 8, !dbg !172
  store ptr %33, ptr %2, align 8, !dbg !173
  br label %34, !dbg !173

34:                                               ; preds = %32, %11
  %35 = load ptr, ptr %2, align 8, !dbg !174
  ret ptr %35, !dbg !174
}

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local signext i32 @main() #0 !dbg !175 {
  %1 = alloca i32, align 4
  %2 = alloca [1 x i64], align 8
  %3 = alloca [2 x i64], align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !178, !DIExpression(), !185)
    #dbg_declare(ptr %3, !186, !DIExpression(), !190)
    #dbg_declare(ptr %4, !191, !DIExpression(), !193)
  store i32 0, ptr %4, align 4, !dbg !193
  br label %8, !dbg !194

8:                                                ; preds = %19, %0
  %9 = load i32, ptr %4, align 4, !dbg !195
  %10 = icmp slt i32 %9, 1, !dbg !197
  br i1 %10, label %11, label %22, !dbg !198

11:                                               ; preds = %8
  %12 = load i32, ptr %4, align 4, !dbg !199
  %13 = sext i32 %12 to i64, !dbg !202
  %14 = getelementptr inbounds [1 x i64], ptr %2, i64 0, i64 %13, !dbg !202
  %15 = call signext i32 @pthread_create(ptr noundef %14, ptr noundef null, ptr noundef @pusher_fn, ptr noundef null) #8, !dbg !203
  %16 = icmp ne i32 %15, 0, !dbg !204
  br i1 %16, label %17, label %18, !dbg !205

17:                                               ; preds = %11
  store i32 1, ptr %1, align 4, !dbg !206
  br label %69, !dbg !206

18:                                               ; preds = %11
  br label %19, !dbg !208

19:                                               ; preds = %18
  %20 = load i32, ptr %4, align 4, !dbg !209
  %21 = add nsw i32 %20, 1, !dbg !209
  store i32 %21, ptr %4, align 4, !dbg !209
  br label %8, !dbg !210, !llvm.loop !211

22:                                               ; preds = %8
    #dbg_declare(ptr %5, !213, !DIExpression(), !215)
  store i32 0, ptr %5, align 4, !dbg !215
  br label %23, !dbg !216

23:                                               ; preds = %34, %22
  %24 = load i32, ptr %5, align 4, !dbg !217
  %25 = icmp slt i32 %24, 2, !dbg !219
  br i1 %25, label %26, label %37, !dbg !220

26:                                               ; preds = %23
  %27 = load i32, ptr %5, align 4, !dbg !221
  %28 = sext i32 %27 to i64, !dbg !224
  %29 = getelementptr inbounds [2 x i64], ptr %3, i64 0, i64 %28, !dbg !224
  %30 = call signext i32 @pthread_create(ptr noundef %29, ptr noundef null, ptr noundef @popper_fn, ptr noundef null) #8, !dbg !225
  %31 = icmp ne i32 %30, 0, !dbg !226
  br i1 %31, label %32, label %33, !dbg !227

32:                                               ; preds = %26
  store i32 1, ptr %1, align 4, !dbg !228
  br label %69, !dbg !228

33:                                               ; preds = %26
  br label %34, !dbg !230

34:                                               ; preds = %33
  %35 = load i32, ptr %5, align 4, !dbg !231
  %36 = add nsw i32 %35, 1, !dbg !231
  store i32 %36, ptr %5, align 4, !dbg !231
  br label %23, !dbg !232, !llvm.loop !233

37:                                               ; preds = %23
    #dbg_declare(ptr %6, !235, !DIExpression(), !237)
  store i32 0, ptr %6, align 4, !dbg !237
  br label %38, !dbg !238

38:                                               ; preds = %47, %37
  %39 = load i32, ptr %6, align 4, !dbg !239
  %40 = icmp slt i32 %39, 1, !dbg !241
  br i1 %40, label %41, label %50, !dbg !242

41:                                               ; preds = %38
  %42 = load i32, ptr %6, align 4, !dbg !243
  %43 = sext i32 %42 to i64, !dbg !245
  %44 = getelementptr inbounds [1 x i64], ptr %2, i64 0, i64 %43, !dbg !245
  %45 = load i64, ptr %44, align 8, !dbg !245
  %46 = call signext i32 @pthread_join(i64 noundef %45, ptr noundef null), !dbg !246
  br label %47, !dbg !247

47:                                               ; preds = %41
  %48 = load i32, ptr %6, align 4, !dbg !248
  %49 = add nsw i32 %48, 1, !dbg !248
  store i32 %49, ptr %6, align 4, !dbg !248
  br label %38, !dbg !249, !llvm.loop !250

50:                                               ; preds = %38
    #dbg_declare(ptr %7, !252, !DIExpression(), !254)
  store i32 0, ptr %7, align 4, !dbg !254
  br label %51, !dbg !255

51:                                               ; preds = %60, %50
  %52 = load i32, ptr %7, align 4, !dbg !256
  %53 = icmp slt i32 %52, 2, !dbg !258
  br i1 %53, label %54, label %63, !dbg !259

54:                                               ; preds = %51
  %55 = load i32, ptr %7, align 4, !dbg !260
  %56 = sext i32 %55 to i64, !dbg !262
  %57 = getelementptr inbounds [2 x i64], ptr %3, i64 0, i64 %56, !dbg !262
  %58 = load i64, ptr %57, align 8, !dbg !262
  %59 = call signext i32 @pthread_join(i64 noundef %58, ptr noundef null), !dbg !263
  br label %60, !dbg !264

60:                                               ; preds = %54
  %61 = load i32, ptr %7, align 4, !dbg !265
  %62 = add nsw i32 %61, 1, !dbg !265
  store i32 %62, ptr %7, align 4, !dbg !265
  br label %51, !dbg !266, !llvm.loop !267

63:                                               ; preds = %51
  %64 = load ptr, ptr @stack, align 8, !dbg !269
  %65 = icmp eq ptr %64, null, !dbg !269
  br i1 %65, label %66, label %67, !dbg !272

66:                                               ; preds = %63
  br label %68, !dbg !272

67:                                               ; preds = %63
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef zeroext 71, ptr noundef @__PRETTY_FUNCTION__.main) #9, !dbg !269
  unreachable, !dbg !269

68:                                               ; preds = %66
  store i32 0, ptr %1, align 4, !dbg !273
  br label %69, !dbg !273

69:                                               ; preds = %68, %32, %17
  %70 = load i32, ptr %1, align 4, !dbg !274
  ret i32 %70, !dbg !274
}

; Function Attrs: nounwind
declare signext i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

declare signext i32 @pthread_join(i64 noundef, ptr noundef) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef zeroext, ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_pr_md_load_ptr(ptr noundef %0) #0 !dbg !275 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !281, !DIExpression(), !282)
    #dbg_declare(ptr %3, !283, !DIExpression(), !282)
  %4 = load ptr, ptr %2, align 8, !dbg !282
  %5 = call ptr asm sideeffect "lwz${1:U}${1:X} $0, $1", "=r,*m,~{memory}"(ptr elementtype(i32) %4) #8, !dbg !282, !srcloc !284
  store ptr %5, ptr %3, align 8, !dbg !282
  %6 = load ptr, ptr %3, align 8, !dbg !282
  ret ptr %6, !dbg !282
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_store() #0 !dbg !285 {
  call void @ck_pr_fence_strict_store(), !dbg !289
  ret void, !dbg !289
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i1 @ck_pr_cas_ptr_value(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 !dbg !290 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
    #dbg_declare(ptr %5, !294, !DIExpression(), !295)
  store ptr %1, ptr %6, align 8
    #dbg_declare(ptr %6, !296, !DIExpression(), !295)
  store ptr %2, ptr %7, align 8
    #dbg_declare(ptr %7, !297, !DIExpression(), !295)
  store ptr %3, ptr %8, align 8
    #dbg_declare(ptr %8, !298, !DIExpression(), !295)
    #dbg_declare(ptr %9, !299, !DIExpression(), !295)
  %10 = load ptr, ptr %5, align 8, !dbg !295
  %11 = load ptr, ptr %7, align 8, !dbg !295
  %12 = load ptr, ptr %6, align 8, !dbg !295
  %13 = call ptr asm sideeffect "1:lwarx $0, 0, $1;cmpw  0, $0, $3;bne-  2f;stwcx. $2, 0, $1;bne-  1b;2:", "=&r,r,r,r,~{memory},~{cc}"(ptr %10, ptr %11, ptr %12) #8, !dbg !295, !srcloc !300
  store ptr %13, ptr %9, align 8, !dbg !295
  %14 = load ptr, ptr %9, align 8, !dbg !295
  %15 = load ptr, ptr %8, align 8, !dbg !295
  store ptr %14, ptr %15, align 8, !dbg !295
  %16 = load ptr, ptr %9, align 8, !dbg !295
  %17 = load ptr, ptr %6, align 8, !dbg !295
  %18 = icmp eq ptr %16, %17, !dbg !295
  ret i1 %18, !dbg !295
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_store() #0 !dbg !301 {
  call void asm sideeffect "sync", "~{memory}"() #8, !dbg !302, !srcloc !303
  ret void, !dbg !302
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_load() #0 !dbg !304 {
  call void @ck_pr_fence_strict_load(), !dbg !305
  ret void, !dbg !305
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_load() #0 !dbg !306 {
  call void asm sideeffect "sync", "~{memory}"() #8, !dbg !307, !srcloc !308
  ret void, !dbg !307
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
!llvm.module.flags = !{!43, !44, !45, !46, !47, !48, !49}
!llvm.ident = !{!50}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "stack", scope: !2, file: !3, line: 16, type: !37, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/stack_empty.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "99be8c5b41f0b7504e3cdccabae5429a")
!4 = !{!5, !6, !11, !18}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_stack_entry", file: !8, line: 35, size: 64, elements: !9)
!8 = !DIFile(filename: "ck/include/ck_stack.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "19674f5fb31e41969a7583ca1d1160b2")
!9 = !{!10}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !7, file: !8, line: 36, baseType: !6, size: 64)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !13)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !14, line: 26, baseType: !15)
!14 = !DIFile(filename: "/usr/powerpc64le-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !16, line: 42, baseType: !17)
!16 = !DIFile(filename: "/usr/powerpc64le-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!17 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!19 = !{!0, !20, !26, !31}
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(scope: null, file: !3, line: 71, type: !22, isLocal: true, isDefinition: true)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 200, elements: !24)
!23 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!24 = !{!25}
!25 = !DISubrange(count: 25)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !3, line: 71, type: !28, isLocal: true, isDefinition: true)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 224, elements: !29)
!29 = !{!30}
!30 = !DISubrange(count: 28)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(scope: null, file: !3, line: 71, type: !33, isLocal: true, isDefinition: true)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 120, elements: !35)
!34 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !23)
!35 = !{!36}
!36 = !DISubrange(count: 15)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_stack_t", file: !8, line: 44, baseType: !38)
!38 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_stack", file: !8, line: 40, size: 128, elements: !39)
!39 = !{!40, !41}
!40 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !38, file: !8, line: 41, baseType: !6, size: 64)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "generation", scope: !38, file: !8, line: 42, baseType: !42, size: 64, offset: 64)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!43 = !{i32 7, !"Dwarf Version", i32 5}
!44 = !{i32 2, !"Debug Info Version", i32 3}
!45 = !{i32 1, !"wchar_size", i32 4}
!46 = !{i32 8, !"PIC Level", i32 2}
!47 = !{i32 7, !"PIE Level", i32 2}
!48 = !{i32 7, !"uwtable", i32 2}
!49 = !{i32 7, !"frame-pointer", i32 2}
!50 = !{!"Debian clang version 19.1.7 (3+b1)"}
!51 = distinct !DISubprogram(name: "pusher_fn", scope: !3, file: !3, line: 18, type: !52, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !54)
!52 = !DISubroutineType(types: !53)
!53 = !{!5, !5}
!54 = !{}
!55 = !DILocalVariable(name: "arg", arg: 1, scope: !51, file: !3, line: 18, type: !5)
!56 = !DILocation(line: 18, column: 23, scope: !51)
!57 = !DILocalVariable(name: "i", scope: !58, file: !3, line: 20, type: !59)
!58 = distinct !DILexicalBlock(scope: !51, file: !3, line: 20, column: 5)
!59 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!60 = !DILocation(line: 20, column: 14, scope: !58)
!61 = !DILocation(line: 20, column: 10, scope: !58)
!62 = !DILocation(line: 20, column: 21, scope: !63)
!63 = distinct !DILexicalBlock(scope: !58, file: !3, line: 20, column: 5)
!64 = !DILocation(line: 20, column: 23, scope: !63)
!65 = !DILocation(line: 20, column: 5, scope: !58)
!66 = !DILocalVariable(name: "entry", scope: !67, file: !3, line: 22, type: !68)
!67 = distinct !DILexicalBlock(scope: !63, file: !3, line: 21, column: 5)
!68 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 64)
!69 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_stack_entry_t", file: !8, line: 38, baseType: !7)
!70 = !DILocation(line: 22, column: 27, scope: !67)
!71 = !DILocation(line: 22, column: 35, scope: !67)
!72 = !DILocation(line: 23, column: 14, scope: !73)
!73 = distinct !DILexicalBlock(scope: !67, file: !3, line: 23, column: 13)
!74 = !DILocation(line: 23, column: 13, scope: !67)
!75 = !DILocation(line: 25, column: 13, scope: !76)
!76 = distinct !DILexicalBlock(scope: !73, file: !3, line: 24, column: 9)
!77 = !DILocation(line: 27, column: 36, scope: !67)
!78 = !DILocation(line: 27, column: 9, scope: !67)
!79 = !DILocation(line: 28, column: 5, scope: !67)
!80 = !DILocation(line: 20, column: 39, scope: !63)
!81 = !DILocation(line: 20, column: 5, scope: !63)
!82 = distinct !{!82, !65, !83, !84}
!83 = !DILocation(line: 28, column: 5, scope: !58)
!84 = !{!"llvm.loop.mustprogress"}
!85 = !DILocation(line: 29, column: 5, scope: !51)
!86 = distinct !DISubprogram(name: "ck_stack_push_upmc", scope: !8, file: !8, line: 54, type: !87, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !54)
!87 = !DISubroutineType(types: !88)
!88 = !{null, !89, !6}
!89 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!90 = !DILocalVariable(name: "target", arg: 1, scope: !86, file: !8, line: 54, type: !89)
!91 = !DILocation(line: 54, column: 37, scope: !86)
!92 = !DILocalVariable(name: "entry", arg: 2, scope: !86, file: !8, line: 54, type: !6)
!93 = !DILocation(line: 54, column: 68, scope: !86)
!94 = !DILocalVariable(name: "stack", scope: !86, file: !8, line: 56, type: !6)
!95 = !DILocation(line: 56, column: 25, scope: !86)
!96 = !DILocation(line: 58, column: 10, scope: !86)
!97 = !DILocation(line: 58, column: 8, scope: !86)
!98 = !DILocation(line: 59, column: 16, scope: !86)
!99 = !DILocation(line: 59, column: 2, scope: !86)
!100 = !DILocation(line: 59, column: 9, scope: !86)
!101 = !DILocation(line: 59, column: 14, scope: !86)
!102 = !DILocation(line: 60, column: 2, scope: !86)
!103 = !DILocation(line: 62, column: 2, scope: !86)
!104 = !DILocation(line: 62, column: 30, scope: !86)
!105 = !DILocation(line: 62, column: 38, scope: !86)
!106 = !DILocation(line: 62, column: 44, scope: !86)
!107 = !DILocation(line: 62, column: 51, scope: !86)
!108 = !DILocation(line: 62, column: 9, scope: !86)
!109 = !DILocation(line: 62, column: 66, scope: !86)
!110 = !DILocation(line: 63, column: 17, scope: !111)
!111 = distinct !DILexicalBlock(scope: !86, file: !8, line: 62, column: 76)
!112 = !DILocation(line: 63, column: 3, scope: !111)
!113 = !DILocation(line: 63, column: 10, scope: !111)
!114 = !DILocation(line: 63, column: 15, scope: !111)
!115 = !DILocation(line: 64, column: 3, scope: !111)
!116 = distinct !{!116, !103, !117, !84}
!117 = !DILocation(line: 65, column: 2, scope: !86)
!118 = !DILocation(line: 67, column: 2, scope: !86)
!119 = distinct !DISubprogram(name: "popper_fn", scope: !3, file: !3, line: 32, type: !52, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !54)
!120 = !DILocalVariable(name: "arg", arg: 1, scope: !119, file: !3, line: 32, type: !5)
!121 = !DILocation(line: 32, column: 23, scope: !119)
!122 = !DILocalVariable(name: "entry", scope: !119, file: !3, line: 34, type: !68)
!123 = !DILocation(line: 34, column: 23, scope: !119)
!124 = !DILocation(line: 35, column: 5, scope: !119)
!125 = !DILocation(line: 35, column: 20, scope: !119)
!126 = !DILocation(line: 35, column: 18, scope: !119)
!127 = !DILocation(line: 35, column: 47, scope: !119)
!128 = distinct !{!128, !124, !129, !84}
!129 = !DILocation(line: 35, column: 55, scope: !119)
!130 = !DILocation(line: 36, column: 10, scope: !119)
!131 = !DILocation(line: 36, column: 5, scope: !119)
!132 = !DILocation(line: 37, column: 5, scope: !119)
!133 = distinct !DISubprogram(name: "ck_stack_pop_upmc", scope: !8, file: !8, line: 96, type: !134, scopeLine: 97, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !54)
!134 = !DISubroutineType(types: !135)
!135 = !{!6, !89}
!136 = !DILocalVariable(name: "target", arg: 1, scope: !133, file: !8, line: 96, type: !89)
!137 = !DILocation(line: 96, column: 36, scope: !133)
!138 = !DILocalVariable(name: "entry", scope: !133, file: !8, line: 98, type: !6)
!139 = !DILocation(line: 98, column: 25, scope: !133)
!140 = !DILocalVariable(name: "next", scope: !133, file: !8, line: 98, type: !6)
!141 = !DILocation(line: 98, column: 33, scope: !133)
!142 = !DILocation(line: 100, column: 10, scope: !133)
!143 = !DILocation(line: 100, column: 8, scope: !133)
!144 = !DILocation(line: 101, column: 6, scope: !145)
!145 = distinct !DILexicalBlock(scope: !133, file: !8, line: 101, column: 6)
!146 = !DILocation(line: 101, column: 12, scope: !145)
!147 = !DILocation(line: 101, column: 6, scope: !133)
!148 = !DILocation(line: 102, column: 3, scope: !145)
!149 = !DILocation(line: 104, column: 2, scope: !133)
!150 = !DILocation(line: 105, column: 9, scope: !133)
!151 = !DILocation(line: 105, column: 16, scope: !133)
!152 = !DILocation(line: 105, column: 7, scope: !133)
!153 = !DILocation(line: 106, column: 2, scope: !133)
!154 = !DILocation(line: 106, column: 30, scope: !133)
!155 = !DILocation(line: 106, column: 38, scope: !133)
!156 = !DILocation(line: 106, column: 44, scope: !133)
!157 = !DILocation(line: 106, column: 51, scope: !133)
!158 = !DILocation(line: 106, column: 9, scope: !133)
!159 = !DILocation(line: 106, column: 65, scope: !133)
!160 = !DILocation(line: 107, column: 7, scope: !161)
!161 = distinct !DILexicalBlock(scope: !162, file: !8, line: 107, column: 7)
!162 = distinct !DILexicalBlock(scope: !133, file: !8, line: 106, column: 75)
!163 = !DILocation(line: 107, column: 13, scope: !161)
!164 = !DILocation(line: 107, column: 7, scope: !162)
!165 = !DILocation(line: 108, column: 4, scope: !161)
!166 = !DILocation(line: 110, column: 3, scope: !162)
!167 = !DILocation(line: 111, column: 10, scope: !162)
!168 = !DILocation(line: 111, column: 17, scope: !162)
!169 = !DILocation(line: 111, column: 8, scope: !162)
!170 = distinct !{!170, !153, !171, !84}
!171 = !DILocation(line: 112, column: 2, scope: !133)
!172 = !DILocation(line: 114, column: 9, scope: !133)
!173 = !DILocation(line: 114, column: 2, scope: !133)
!174 = !DILocation(line: 115, column: 1, scope: !133)
!175 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 40, type: !176, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !54)
!176 = !DISubroutineType(types: !177)
!177 = !{!59}
!178 = !DILocalVariable(name: "pushers", scope: !175, file: !3, line: 42, type: !179)
!179 = !DICompositeType(tag: DW_TAG_array_type, baseType: !180, size: 64, elements: !183)
!180 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !181, line: 27, baseType: !182)
!181 = !DIFile(filename: "/usr/powerpc64le-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!182 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!183 = !{!184}
!184 = !DISubrange(count: 1)
!185 = !DILocation(line: 42, column: 15, scope: !175)
!186 = !DILocalVariable(name: "poppers", scope: !175, file: !3, line: 43, type: !187)
!187 = !DICompositeType(tag: DW_TAG_array_type, baseType: !180, size: 128, elements: !188)
!188 = !{!189}
!189 = !DISubrange(count: 2)
!190 = !DILocation(line: 43, column: 15, scope: !175)
!191 = !DILocalVariable(name: "i", scope: !192, file: !3, line: 45, type: !59)
!192 = distinct !DILexicalBlock(scope: !175, file: !3, line: 45, column: 5)
!193 = !DILocation(line: 45, column: 14, scope: !192)
!194 = !DILocation(line: 45, column: 10, scope: !192)
!195 = !DILocation(line: 45, column: 21, scope: !196)
!196 = distinct !DILexicalBlock(scope: !192, file: !3, line: 45, column: 5)
!197 = !DILocation(line: 45, column: 23, scope: !196)
!198 = !DILocation(line: 45, column: 5, scope: !192)
!199 = !DILocation(line: 47, column: 37, scope: !200)
!200 = distinct !DILexicalBlock(scope: !201, file: !3, line: 47, column: 13)
!201 = distinct !DILexicalBlock(scope: !196, file: !3, line: 46, column: 5)
!202 = !DILocation(line: 47, column: 29, scope: !200)
!203 = !DILocation(line: 47, column: 13, scope: !200)
!204 = !DILocation(line: 47, column: 64, scope: !200)
!205 = !DILocation(line: 47, column: 13, scope: !201)
!206 = !DILocation(line: 49, column: 13, scope: !207)
!207 = distinct !DILexicalBlock(scope: !200, file: !3, line: 48, column: 9)
!208 = !DILocation(line: 51, column: 5, scope: !201)
!209 = !DILocation(line: 45, column: 39, scope: !196)
!210 = !DILocation(line: 45, column: 5, scope: !196)
!211 = distinct !{!211, !198, !212, !84}
!212 = !DILocation(line: 51, column: 5, scope: !192)
!213 = !DILocalVariable(name: "i", scope: !214, file: !3, line: 53, type: !59)
!214 = distinct !DILexicalBlock(scope: !175, file: !3, line: 53, column: 5)
!215 = !DILocation(line: 53, column: 14, scope: !214)
!216 = !DILocation(line: 53, column: 10, scope: !214)
!217 = !DILocation(line: 53, column: 21, scope: !218)
!218 = distinct !DILexicalBlock(scope: !214, file: !3, line: 53, column: 5)
!219 = !DILocation(line: 53, column: 23, scope: !218)
!220 = !DILocation(line: 53, column: 5, scope: !214)
!221 = !DILocation(line: 55, column: 37, scope: !222)
!222 = distinct !DILexicalBlock(scope: !223, file: !3, line: 55, column: 13)
!223 = distinct !DILexicalBlock(scope: !218, file: !3, line: 54, column: 5)
!224 = !DILocation(line: 55, column: 29, scope: !222)
!225 = !DILocation(line: 55, column: 13, scope: !222)
!226 = !DILocation(line: 55, column: 64, scope: !222)
!227 = !DILocation(line: 55, column: 13, scope: !223)
!228 = !DILocation(line: 57, column: 13, scope: !229)
!229 = distinct !DILexicalBlock(scope: !222, file: !3, line: 56, column: 9)
!230 = !DILocation(line: 59, column: 5, scope: !223)
!231 = !DILocation(line: 53, column: 39, scope: !218)
!232 = !DILocation(line: 53, column: 5, scope: !218)
!233 = distinct !{!233, !220, !234, !84}
!234 = !DILocation(line: 59, column: 5, scope: !214)
!235 = !DILocalVariable(name: "i", scope: !236, file: !3, line: 61, type: !59)
!236 = distinct !DILexicalBlock(scope: !175, file: !3, line: 61, column: 5)
!237 = !DILocation(line: 61, column: 14, scope: !236)
!238 = !DILocation(line: 61, column: 10, scope: !236)
!239 = !DILocation(line: 61, column: 21, scope: !240)
!240 = distinct !DILexicalBlock(scope: !236, file: !3, line: 61, column: 5)
!241 = !DILocation(line: 61, column: 23, scope: !240)
!242 = !DILocation(line: 61, column: 5, scope: !236)
!243 = !DILocation(line: 63, column: 30, scope: !244)
!244 = distinct !DILexicalBlock(scope: !240, file: !3, line: 62, column: 5)
!245 = !DILocation(line: 63, column: 22, scope: !244)
!246 = !DILocation(line: 63, column: 9, scope: !244)
!247 = !DILocation(line: 64, column: 5, scope: !244)
!248 = !DILocation(line: 61, column: 39, scope: !240)
!249 = !DILocation(line: 61, column: 5, scope: !240)
!250 = distinct !{!250, !242, !251, !84}
!251 = !DILocation(line: 64, column: 5, scope: !236)
!252 = !DILocalVariable(name: "i", scope: !253, file: !3, line: 66, type: !59)
!253 = distinct !DILexicalBlock(scope: !175, file: !3, line: 66, column: 5)
!254 = !DILocation(line: 66, column: 14, scope: !253)
!255 = !DILocation(line: 66, column: 10, scope: !253)
!256 = !DILocation(line: 66, column: 21, scope: !257)
!257 = distinct !DILexicalBlock(scope: !253, file: !3, line: 66, column: 5)
!258 = !DILocation(line: 66, column: 23, scope: !257)
!259 = !DILocation(line: 66, column: 5, scope: !253)
!260 = !DILocation(line: 68, column: 30, scope: !261)
!261 = distinct !DILexicalBlock(scope: !257, file: !3, line: 67, column: 5)
!262 = !DILocation(line: 68, column: 22, scope: !261)
!263 = !DILocation(line: 68, column: 9, scope: !261)
!264 = !DILocation(line: 69, column: 5, scope: !261)
!265 = !DILocation(line: 66, column: 39, scope: !257)
!266 = !DILocation(line: 66, column: 5, scope: !257)
!267 = distinct !{!267, !259, !268, !84}
!268 = !DILocation(line: 69, column: 5, scope: !253)
!269 = !DILocation(line: 71, column: 5, scope: !270)
!270 = distinct !DILexicalBlock(scope: !271, file: !3, line: 71, column: 5)
!271 = distinct !DILexicalBlock(scope: !175, file: !3, line: 71, column: 5)
!272 = !DILocation(line: 71, column: 5, scope: !271)
!273 = !DILocation(line: 73, column: 5, scope: !175)
!274 = !DILocation(line: 74, column: 1, scope: !175)
!275 = distinct !DISubprogram(name: "ck_pr_md_load_ptr", scope: !276, file: !276, line: 108, type: !277, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !54)
!276 = !DIFile(filename: "ck/include/gcc/ppc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fa9350cbb5c8cc386a29ef93d7cb3fc7")
!277 = !DISubroutineType(types: !278)
!278 = !{!5, !279}
!279 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !280, size: 64)
!280 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!281 = !DILocalVariable(name: "target", arg: 1, scope: !275, file: !276, line: 108, type: !279)
!282 = !DILocation(line: 108, column: 1, scope: !275)
!283 = !DILocalVariable(name: "r", scope: !275, file: !276, line: 108, type: !5)
!284 = !{i64 2147965733}
!285 = distinct !DISubprogram(name: "ck_pr_fence_store", scope: !286, file: !286, line: 117, type: !287, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!286 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!287 = !DISubroutineType(types: !288)
!288 = !{null}
!289 = !DILocation(line: 117, column: 1, scope: !285)
!290 = distinct !DISubprogram(name: "ck_pr_cas_ptr_value", scope: !276, file: !276, line: 188, type: !291, scopeLine: 188, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !54)
!291 = !DISubroutineType(types: !292)
!292 = !{!293, !5, !5, !5, !5}
!293 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!294 = !DILocalVariable(name: "target", arg: 1, scope: !290, file: !276, line: 188, type: !5)
!295 = !DILocation(line: 188, column: 1, scope: !290)
!296 = !DILocalVariable(name: "compare", arg: 2, scope: !290, file: !276, line: 188, type: !5)
!297 = !DILocalVariable(name: "set", arg: 3, scope: !290, file: !276, line: 188, type: !5)
!298 = !DILocalVariable(name: "value", arg: 4, scope: !290, file: !276, line: 188, type: !5)
!299 = !DILocalVariable(name: "previous", scope: !290, file: !276, line: 188, type: !5)
!300 = !{i64 2147971582}
!301 = distinct !DISubprogram(name: "ck_pr_fence_strict_store", scope: !276, file: !276, line: 81, type: !287, scopeLine: 81, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!302 = !DILocation(line: 81, column: 1, scope: !301)
!303 = !{i64 2147963564}
!304 = distinct !DISubprogram(name: "ck_pr_fence_load", scope: !286, file: !286, line: 116, type: !287, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!305 = !DILocation(line: 116, column: 1, scope: !304)
!306 = distinct !DISubprogram(name: "ck_pr_fence_strict_load", scope: !276, file: !276, line: 83, type: !287, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!307 = !DILocation(line: 83, column: 1, scope: !306)
!308 = !{i64 2147963970}
