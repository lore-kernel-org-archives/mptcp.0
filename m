Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490128;
	b=QGWmze/1v3a1tpQawmnZJIYycaltu/jT+4Mog3NUR95nFxh80yRsjrGnBWmo/x3CcFfF
	 +hTd368VPWPCfuK4glvSjOT1eyOh6ASMeRUgK9nDMAa3liXAdqVN2hvDNAa+xmSTiz/XT
	 Hg9dnza5ffeZrdClQFuQMSOI7cnaQn1QfX8F1J4rfytuHWo+U0G8e8tHa9q7FLkVMKxGc
	 EvsahO3uUEOzV43zG4ye+zMCmISgPpbLRiYjkTsT/4ruE9pUvCBGUYXBTsrB1IsjyQRF3
	 P8Y0YJYkq0MjttynmM1kNaK536VuadRogLjUbLONd+9sWKleCt602RUNkU/m56fXNbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490128;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7sdvjF6iCKmz4R2/7rCYmdukjVUGCRXWEkRMK30BOOY=;
	b=aiNOov85rDPb8u3NHKlXa59TItzMsy2ZvOF95yCNj6PGy8ldXl68w5zrjSFG4839eVT+
	 zWpX2D4OxkkpXxG7c6OQoeyxAf/qw8BBEzjiaBYO0Wg4gCo2ElLgMUNwY5COnn+yQyzWI
	 hJ1veqpphChewN9F4S38PRrp8+cCKYd8AdBLhZWJDSLgj2FYNwMe2cSdxFTwKrl+WWlJH
	 +1yTwitIY5LBTBaoa+qZfvDy1KC3oVZYBF5TP6ExbhsEe3OOQzQCKybTgQ4WPGzmRkZ+U
	 sxYv6u8iPK6af89+MerrgDmbWJ5m8qNLz3L4k2+drgx20C/aEFXXm7uSj8tapohijjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcxWQWPa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C198F606A33B;
	Thu, 17 Dec 2026 06:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcxWQWPa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF7B71F01568;
	Thu, 17 Dec 2026 06:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490128;
	bh=7sdvjF6iCKmz4R2/7rCYmdukjVUGCRXWEkRMK30BOOY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UcxWQWPatguwAPxCrShesRah4qUsGFZotRwD45oA01RTF5gFv8hplVPqmz2xWiiRc
	 bzVbyQPzgy/Y9PspG3FpYKqYv/y9xJvSWIVNInFBtuXTlxK+gkSZbEAzqLqEymGBG8
	 bN5ob9b0b9umSadMf9omYHaUiQMxTk6bzcu7ZjRYI/ne3nef6HUSt1H/9tReLj35zn
	 /EojLLgm/+z1XVnDA9tRlC+hdV4yliC03rcNUIw61Dh2r4nKC7+sN6iE58KBMKFlFG
	 l+/B5kN2t7HIsHrr0VWaJm+/kjFznv0iWkrYbh8r2Q6pOqwXl4MzrEgwPRCrQep6Qu
	 AXoFrbtYw6Bsw==
Subject: Re: [PATCH net-next 09/13] selftests: mptcp: join: check re-adding
 signal+subflow ID 0 endp
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org, mptcp@lists.linux.dev
Date: Thu, 17 Dec 2026 06:48:47 +0000
Message-ID: <179749012750.3147.10838414537584302048@kernel.org>
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-9-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-9-93da7d8d2e37@kernel.org>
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

- [Low] selftests: mptcp: mark_as_skipped() exits without killing
  tests_pid

--

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> @@ -4387,17 +4387,26 @@ endpoint_tests()
>  		ip netns exec "${ns2}" nft insert rule ip filter OUTPUT \
>  			ip saddr 10.0.1.2 meta l4proto tcp \
>  			"${RM_ADDR_OFFSETS}" drop || nft=0
> -		local i
> +		# No ADD_ADDR to ns1: it could try to connect back to ns2's port
> +		local i flags="subflow" signal="signal,subflow"
> +		ip netns exec "${ns2}" sysctl -q net.mptcp.add_addr_timeout=0
> +		if ! ip netns exec "${ns2}" nft insert rule ip filter OUTPUT \
> +				meta l4proto tcp \
> +				tcp option mptcp subtype add-addr drop; then
> +			mark_as_skipped "unable to set the 'add addr' rule"
> +			signal="subflow"
> +		fi
>  		for i in $(seq 3); do
>  			pm_nl_del_endpoint $ns2 1 10.0.1.2
>  			sleep 0.5
>  			chk_subflow_nr "after delete id 0 ($i)" 2
>  			chk_mptcp_info subflows 2 subflows 2 # only decr for additional sf
>  
> -			pm_nl_add_endpoint $ns2 10.0.1.2 id 1 dev ns2eth1 flags subflow
> +			pm_nl_add_endpoint $ns2 10.0.1.2 id 1 dev ns2eth1 flags "${flags}"
>  			wait_mpj $((3 + i))
>  			chk_subflow_nr "after re-add id 0 ($i)" 3
>  			chk_mptcp_info subflows 3 subflows 3
> +			flags="${signal}" # ID 0 not counted as used either
>  		done
>  		[ "${nft}" = 1 ] && ip netns exec "${ns2}" nft flush chain ip filter OUTPUT
>  
>

[Severity: Low]
If SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=1 is set, mark_as_skipped()
goes through mptcp_lib_fail_if_expected_feature(), which does an
immediate exit ${KSFT_FAIL}. Everywhere else in mptcp_join.sh,
mark_as_skipped() is reached from reset_*() or continue_if(), before
any background job is running.

Here it is called after start_events(), and after run_tests has been
started in the background as tests_pid. The exit therefore bypasses
mptcp_lib_kill_group_wait $tests_pid and kill_events_pids.

The EXIT trap then runs cleanup_partial() and mptcp_lib_ns_exit().
These only kill the processes inside ns1 and ns2 and remove the
/tmp/${ns}.{nstat,out} files. The run_tests subshell lives in the
root netns, so it survives.

Once mptcp_connect is killed, do_transfer() carries on and
mptcp_lib_nstat_get() recreates /tmp/${ns}.out after it has been
removed. fail_test() and the stats dump are then printed after the
script has already exited.

The final result is still KSFT_FAIL, so the impact is limited to
stray files and confusing output. Could the add-addr rule be probed
before run_tests is started in the background? Or could the skip be
reported only once tests_pid and the events have been stopped?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37%40kernel.org
