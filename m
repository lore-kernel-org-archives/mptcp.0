Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802256;
	b=LqkFh1JokHs23ELzqgLZmYo4RNviNahTY5IfSlZyG/qfma2WPpALEnvB+2TsSSVf42RI
	 QWikQUQ8YmO1sUXk+D0kJ/eyZCAWykgFR/Qg1W8HruTLT/79F5fLWNCBfCghkndaGHKTz
	 Nb1UhsTKZbpBw2VRi2FXVqO9twy+cmFWFw6mq0Sw/qM1GDYLjEV1HrKeHLwjezHwLycMq
	 zrMRrC+eIH4ls8kmWU/yOI+yWErQ9Qj4oQwY2GyakPWVyMwPx1XWF2fnXam1CJ0HkoWB9
	 b/CJMtLa6y67S2dI89jXo7ImWo6Nol7bigeXSEX/Fw8VjfkIwe/wM9HVFv/kuonHeVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802256;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zbJTWzyJ0BESRsFTvQaDfIe1BAXB4J0s/7i0oJBiGGk=;
	b=M6P9NaZ2TM19kC1QBQbekZ4DVuxrTyzO32vJ11oHHaEWqwTw4y471ryWuqzC+mdZ8w3c
	 PeI2J7+UygpzSnhmT4toSb//a0sYfRvc1DOVYaxsHQRawhWOG5gFGYPj/Flv/HvtZHpnf
	 1mrHIFW/F2Z34nIqpdPeAL4Mv2f6ORUO0Pg0A5EXBjQLRRtFlaWDEZaagMycKW0ESMhmt
	 edLUioKva1rvge2+SHeEspbUNXS85S1tMb57StwMTyg3F04vOmXwnGOzwysEvYdKOoSS6
	 2CzWSB4K8zX0KHJ82U+QEyLdGXlDeGAp4l1XFx2foc1K82ay1gpCflW0hqTr5IrXgAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i76WjppA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B40606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i76WjppA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E831F000E0;
	Fri,  1 Jan 2027 11:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802256;
	bh=zbJTWzyJ0BESRsFTvQaDfIe1BAXB4J0s/7i0oJBiGGk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=i76WjppAkpSttYgsdVxgmF5wXcpW+9xU01B3tiOBiUXaFLeqXrApwzUu5LCcH/JVu
	 OnFwQo5PRU3hBxVeah0vJGmKLhJ0XCVMXeLhdAcmEWvo4M+3YR+kk+1ktQ7pUwZWnC
	 OpfGTvAMNiK1/U6llhEtqJwhyUFNVsPPWitae3cuj1LRuEB3FR58inQSruOs+kKqXD
	 Bh7pfyMqHioaROCIThQ8Y+WCDnaHX9ovvW4IMrf95oxMByQ9pMCNXFmMupEfuXkDgs
	 J0bSY8wn8I4Iw2/uxn/R0vqsBiauCDkeba+1ndW3JzyGWF1X+P2uiXqLdc7HJ6tzvy
	 PZF6KzXCY809Q==
Subject: Re: [PATCH mptcp-next mptcp-net v11 20/21] selftests: mptcp: join:
 explicitly remove userspace pm addresses
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:35 +0000
Message-ID: <179880225598.3131.4488997943511699947@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-20-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-20-22f201fcdea3@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In tools/testing/selftests/net/mptcp/mptcp_join.sh,
  userspace_pm_has_addr() treats any empty 'pm_nl_ctl get' output as an…

--

selftests: mptcp: join: explicitly remove userspace pm addresses

This commit updates the userspace PM selftests in mptcp_join.sh to remove
address IDs explicitly, now that the entries are no longer removed when a
subflow is destroyed. It also adjusts the expected RM_ADDR counts, and adds
a userspace_pm_has_addr() helper so the removal is only done when the address
is still there, to support older kernels.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 34d98ae124511..e341537d25032 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -3964,6 +3964,19 @@ userspace_pm_get_addr()
>  	ip netns exec $1 ./pm_nl_ctl get $2 token $tk
>  }
>  
> +# $1: ns ; $2: id
> +# With older kernels, an address was removed with its subflow
> +userspace_pm_has_addr()
> +{
> +	[ -n "$(userspace_pm_get_addr $1 $2 2>/dev/null)" ] && return 0
> +
> +	if mptcp_lib_expect_all_features; then
> +		print_check "addr ${2} kept after rm_sf"
> +		fail_test "addr not found"
> +	fi
> +	return 1
> +}

[Severity: Low]
This isn't a bug, and the fallback for older kernels looks intentional, but
could userspace_pm_has_addr() print something when the address is not found
and SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=1 is not set?

In that case, any empty output from pm_nl_ctl get is handled as an older
kernel that removed the address with its subflow, and the helper returns 1
without a message.

userspace_tests() then skips the explicit removal and keeps the old
expectations. If a newer kernel went back to dropping the entry when the
subflow is destroyed, would a default run still pass with no hint about it?

A failing get is also seen as a missing address, since stderr is discarded.
If the entry is in fact still installed, the userspace_pm_chk_dump_addr()
call that follows should catch it, or print a skip if the dump is not
supported.

Would an info or skip line in this path be enough to make the fallback
visible?

[ ... ]

> @@ -4169,12 +4183,16 @@ userspace_tests()
>  		userspace_pm_chk_get_addr "${ns1}" "20" "id 20 flags signal 10.0.3.1"
>  		userspace_pm_rm_sf $ns1 "::ffff:10.0.2.1" $MPTCP_LIB_EVENT_SUB_ESTABLISHED
>  		wait_event ns2 MPTCP_LIB_EVENT_SUB_CLOSED 1
> +		if userspace_pm_has_addr $ns1 10; then
> +			userspace_pm_rm_addr $ns1 10
> +			rm_addr_nr=2
> +		fi
>  		userspace_pm_chk_dump_addr "${ns1}" \
> -			"id 20 flags signal 10.0.3.1" "after rm_sf 10"
> +			"id 20 flags signal 10.0.3.1" "after rm_addr 10"

Related to the comment above: when userspace_pm_has_addr() returns 1, no
rm_addr is done here, but the check is still labelled "after rm_addr 10".
The same applies to "after rm_addr 20" in the ns2 subtest below.

Could the label reflect which path was taken?

[ ... ]

> @@ -4205,9 +4223,13 @@ userspace_tests()
>  		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
>  		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
>  		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 1
> +		if userspace_pm_has_addr $ns2 20; then
> +			userspace_pm_rm_addr $ns2 20 nowait
> +		fi
>  		userspace_pm_chk_dump_addr "${ns2}" \
>  			"" \
> -			"after rm_sf 20"
> +			"after rm_addr 20"

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
