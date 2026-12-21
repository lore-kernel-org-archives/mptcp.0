Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860328;
	b=rlXsg0T+Ukro41vMd+jSSuWF2DYTcozYZklErJapxgn5nB1LS0WIUbpD5tC+fecdDM6E
	 Gd9QOFBbkyiZI2rUSM6+e88IQm6LigUQ3y4FMdKI70TZiUbzbHCglqnOat+TEWDA6exph
	 Aijvw4gFrZS/0dzbwFvfE+JVCU+cBKkspizk3BMq82rBINjZSNpw/ryWO1FZDEcE7iGLR
	 dVR58XN6HMVfy+/v0/tYm0MgvvtcbnahuxW8XT33OISLEsgKmVho1IRDTp5IFc+TM1Q+j
	 8lYUkMR9+7uKouz1pTI99obzU1BzHj7iQVF9l4u6YEQw3939+WF9aSl3SYkbw7AlD0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860328;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FPF3KHE/mn9qHfleWF9DLPEr+TU+HLpppOvTKec8x38=;
	b=dKVA5vLL4kzykT3sfRuy4MJ8H24ca6bOTnAT8oGR4u+mWy8Vp2xZ8j3o2cmlb+yIGX/d
	 sYwCstOnUvW/O+TyrZXHMALiLrfBzhg9mRLBXL75nNk9bWE/9vt5JMh0+RY25RJYFfZoS
	 pibUhtfDVofSzfY9LlBQgC+Suh14S1Y6A4RnfwsHLxJx8lvxkmadakyADzCwLaJGI4/uq
	 NiYiK9MSZTcmjucVkT9aV4rqTsUayODrby+pLXjLRScRzoXORoYRXHzjgwpqE1Izo2qDJ
	 /7vRP/UqMMCtwTYO+FAYllkHEW7kqlN9xaM8/vgoAWmj9Yj6H71NrAnXga3/sA9OsPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQ6Sba7C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EDA606A6B0
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 13:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQ6Sba7C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F39C31F000DA;
	Mon, 21 Dec 2026 13:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860328;
	bh=FPF3KHE/mn9qHfleWF9DLPEr+TU+HLpppOvTKec8x38=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WQ6Sba7C3Wgw/T+Jg9ckhQ2V7zsIkE8pmrZ5/xv/NwvDvaDKqI6l0al3BSG3VnmE6
	 VEfLYBRc0/IupHC+Z9vFUl2lKs5b+eKJ9oGRl7GN4G62+ZTNWnALyvLCNRtUeYKo1s
	 WnagH9wpLzWQ/AfjV3PJshIWa8fJ66zmkWexeYqdgphreuqt84p50mkewWmfXAQSCn
	 YJPOw+HYO9Kcjq2+JkARA8T8Z5UoH0xv2tmmy8ncCiessFykyhQaEkDHQ4Wj5Yo+0h
	 RmiAQpZiFpqtInbK7gL9DAdN3GuXYkcuvcHXR8TI4bq/ANAwePR86HF093Z1lg9Au4
	 gJSOqYAj0uCdA==
Subject: Re: [PATCH v17 6/6] selftests: mptcp: cover msg_zerocopy test
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Mon, 21 Dec 2026 13:38:47 +0000
Message-ID: <179786032757.3145.15296729346769412513@kernel.org>
In-Reply-To: <718c01f21c9254dea9a03e54dcd6936b1147cf83.1797725557.git.geliang@kernel.org>
References: <718c01f21c9254dea9a03e54dcd6936b1147cf83.1797725557.git.geliang@kernel.org>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new wrapper
  tools/testing/selftests/net/mptcp/msg_zerocopy.sh records 'ok…
- [Low] The extra SG-off round can be skipped without anyone noticing,
  even when SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=1.
- [Low] selftests: mptcp: msg_zerocopy build rule omits LOCAL_HDRS and
  quiet wrappers

--

selftests: mptcp: cover msg_zerocopy test

This adds an MPTCP selftest wrapper. For IPv4 and IPv6, the wrapper runs
../msg_zerocopy.sh in tcp mode and then in mptcp mode, and reports each
run as TAP output. The patch also builds msg_zerocopy from
../msg_zerocopy.c, installs the net script via TEST_INCLUDES, and enables
CONFIG_DUMMY.

> diff --git a/tools/testing/selftests/net/mptcp/msg_zerocopy.sh b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
> new file mode 100755
> index 0000000000000..6ed81993c00bc
> --- /dev/null
> +++ b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
> @@ -0,0 +1,35 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +
> +. "$(dirname "${0}")/mptcp_lib.sh"
> +
> +mptcp_lib_check_mptcp
> +mptcp_lib_check_tools ip

[Severity: Low]
This only checks for ip. In tcp and mptcp modes, ../msg_zerocopy.sh also
runs an extra sg off round, and that round needs ethtool. If ethtool is
missing, or cannot disable SG on the device, the round is skipped and a
message is printed:

tools/testing/selftests/net/msg_zerocopy.sh:
if [[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]]; then
	if ip netns exec "${NS1}" ethtool -K "${DEV}" sg off 2>/dev/null &&
	   ip netns exec "${NS2}" ethtool -K "${DEV}" sg off 2>/dev/null; then
		echo -e "\nipv${IP} ${TXMODE} sg off\n"
		do_test "-z ${EXTRA_ARGS}"
	else
		echo "SKIP: sg off round (ethtool failed to disable SG)"
	fi
fi

ret is left unchanged, so the net script still exits 0. The wrapper then
records that as KSFT_PASS. mptcp_lib_fail_if_expected_feature() is only
called on the KSFT_SKIP path.

That round is the only coverage of the non-SG MPTCP zerocopy path. Can
that path go untested while TAP still reports "ok msg_zerocopy mptcp
IPv4", even with SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=1? This also
seems to contradict the commit message's statement that "a regression
can not pass silently".

Could the wrapper check for ethtool too? mptcp_lib_check_tools() has no
ethtool case today. Alternatively, the net script could report the
partial skip in its exit code.

> +
> +cd "$(dirname "${0}")" || exit ${KSFT_FAIL}
> +
> +ret=${KSFT_SKIP}
> +
> +for fam in 4 6; do
> +	for proto in tcp mptcp; do
> +		rc=0
> +		../msg_zerocopy.sh "${fam}" "${proto}" -t 1 || rc=$?
> +		case "${rc}" in
> +		"${KSFT_PASS}")
> +			mptcp_lib_result_code "${KSFT_PASS}" "msg_zerocopy ${proto} IPv${fam}"

[Severity: Medium]
Can a 0 exit status from ../msg_zerocopy.sh detect missing zerocopy
completions for MPTCP?

In msg_zerocopy.c, do_recv_remaining_completions() only prints a message
when notifications are missing:

	if (completions < expected_completions)
		fprintf(stderr, "missing notifications: %lu < %lu\n",
			completions, expected_completions);

exitcode is only set in do_recv_completion(), when a notification
arrives with an unexpected ee_code. If no notification arrives at all,
exitcode stays 0 and main() returns 0.

In do_test() in msg_zerocopy.sh, the receiver runs in the background.
It is collected with a bare wait, so its exit status is dropped:

	ip netns exec "${NS2}" "${BIN}" "-${IP}" -i "${DEV}" -t 2 -C 2 \
		-S "${SADDR}" -D "${DADDR}" ${ARGS} -r "${RXMODE}" &
	sleep 0.2
	ip netns exec "${NS1}" "${BIN}" "-${IP}" -i "${DEV}" -t 1 -C 3 \
		-S "${SADDR}" -D "${DADDR}" ${ARGS} "${TXMODE}" -Z 0 || ret=1
	wait

Suppose the new MPTCP MSG_ZEROCOPY code leaked a ubuf_info reference,
so the completion is never reported. Or suppose SO_ZEROCOPY propagation
broke and MSG_ZEROCOPY was quietly ignored on the MPTCP socket. Wouldn't
the wrapper still record "ok msg_zerocopy mptcp IPv4" and "ok
msg_zerocopy mptcp IPv6" in both cases?

These weak checks in msg_zerocopy.c and msg_zerocopy.sh predate this
series and affect TCP too. However, this wrapper relies on them as its
only regression detection for the new feature, and the commit message
says "a regression can not pass silently".

> +			[[ "${ret}" == "${KSFT_FAIL}" ]] || ret=${KSFT_PASS}
> +			;;

[ ... ]

> diff --git a/tools/testing/selftests/net/mptcp/Makefile b/tools/testing/selftests/net/mptcp/Makefile
> --- a/tools/testing/selftests/net/mptcp/Makefile
> +++ b/tools/testing/selftests/net/mptcp/Makefile
> @@ -32,8 +34,11 @@ TEST_FILES := \
>  	settings \
>  # end of TEST_FILES
>  
> -TEST_INCLUDES := ../lib.sh $(wildcard ../lib/sh/*.sh)
> +TEST_INCLUDES := ../lib.sh ../msg_zerocopy.sh $(wildcard ../lib/sh/*.sh)
>  
>  EXTRA_CLEAN := *.pcap
>  
>  include ../../lib.mk
> +
> +$(OUTPUT)/msg_zerocopy: ../msg_zerocopy.c
> +	$(LINK.c) $^ $(LDLIBS) -o $@

[Severity: Low]
This explicit rule replaces the generic $(OUTPUT)/%:%.c rule from
lib.mk for msg_zerocopy, and it drops two things that rule provides.

First, the only prerequisite is ../msg_zerocopy.c. The generic rule
also depends on $(LOCAL_HDRS), which lib.mk fills with
$(selfdir)/kselftest.h and $(selfdir)/kselftest_harness.h.
msg_zerocopy.c includes ../kselftest.h. After that header changes, an
incremental build of the mptcp directory keeps the old msg_zerocopy
binary, while the copy built from net/ is rebuilt.

Second, the recipe has no $(call msg,CC,,$@) and no $(Q) prefix. A
default V=0 build prints the full compiler command line for this
target, while every other binary in the directory only prints the
short CC line.

This is build hygiene only, with no runtime impact. Would something
like the following work, matching what lib.mk does?

$(OUTPUT)/msg_zerocopy: ../msg_zerocopy.c $(LOCAL_HDRS)
	$(call msg,CC,,$@)
	$(Q)$(LINK.c) $(filter-out $(LOCAL_HDRS),$^) $(LDLIBS) -o $@

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797725557.git.geliang%40kernel.org
