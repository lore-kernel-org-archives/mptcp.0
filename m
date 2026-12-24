Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111421;
	b=HInROfGB5zByFw4SCzeHxotKRox5ogVW6hyjeqph2N8/eyLM3r1xkJ6U68nJuHhtDtoF
	 JCnryyEdMJJevmNtwqtldq+1BrqurALeIddp9pggnCf6w/o0tBMUT5eiNrvTIsLN98F88
	 +Pdl6oQK9y/UjFqf6IJJ3d7aEIXQ9Gsedf5EO6fojtfyZFAVlkdb339Ws4a6/VlyqNZk9
	 qGkXdJDfRbfYjueQlO19S4K4mrTpDfsr0EgZ6ItTk35EoBeK/Z2MlYhEPzBvP9DJ6Q9z6
	 6F6RvdFrDh8h9aC05cpqI/aOex4AJF3n8frxwrCZNUaAcr4ahfBrYTLvWmYYBM8/nGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111421;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WN69gQKgmml86N4FNhkZkF1mNcIvG37TfOjtbLiNQ7E=;
	b=mvSsMWMhBmbiSuY467gaG8PoDphWEHHwaioVpA36p+S5UcempvfDkiEVJvxlePA9rrmi
	 hNJX2lyypqwGYzTdgMQc+BPfR/VxmhDQ/2zfn1hr3X3Sx5vKAH9lfevKk8pFGJYZ7sT7o
	 s8oErdqG0pcdaJxjHjyxX/UHNeMciEDPmpc/TYk4vk7g6Da4rwsUPNi2TncFuk9L6qfPK
	 JfMeZRdqmlPwxaSjOKqulIAfvS1kKdsrCya0894dEfYU3KlTB4A5Kgvd0YgBvH2HigutR
	 PehyBdggU4OVBeR+OLgWikg93T+K6lS4CnCi2QxgFBW+28L0ziyylstRPle4VGxTzmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZpSn+os;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7640606A320
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZpSn+os
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62DA31F000D9;
	Thu, 24 Dec 2026 11:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798111421;
	bh=WN69gQKgmml86N4FNhkZkF1mNcIvG37TfOjtbLiNQ7E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cZpSn+osA/7jOB4EWqt5IVo75g3gbmWKbvvIb3ORrSbiKeyYU2rvRNAufWv2b+N7O
	 IOY6JBoc3eszk6Tja+HdC/IcPfvT4Er8F/FcDls4zkiRqPTw2LRzQpsbu574jR3CjB
	 RRgfzJeAPeNuXtL1dVpDHgN48VrhKZZi2dVgZWK4gn1+kB3t0jZMqDwMNvx6Ipjst6
	 nYQgfc7uDk1Jq8mpSxNn5FJKe3bZrwuQOlzOZU8mcd7hralimZTmXvwONDwOF9NyEt
	 inhnc556amNmKbJrkua+ftJEk4mi2ii8cVqTbWMo/g23bQUpNtE/yGtu4XD2HXwLfl
	 M5AnbH4MB8a6Q==
Message-ID: <sashiko-outbox-287234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v9 14/19] selftests: mptcp: join:
 check userspace PM local addr
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-14-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
 <20261224-mptcp-pm-userspace-id0-case-v9-14-b2d3d2611e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 11:23:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests: mptcp: flawed local_addr_used gating in
  userspace_tests()
--

commit c926a779ee16b1f52e14e36f9b99a94af7d62628
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

selftests: mptcp: join: check userspace PM local addr

This commit extends the userspace PM join selftests to check the
local_addr_used counter after adding and removing addresses, and to verify
that failed subflow creation does not alter existing or missing local
address entries.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/test=
ing/selftests/net/mptcp/mptcp_join.sh
> index 605991b908f6d..34d98ae124511 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -4157,6 +4157,11 @@ userspace_tests()
>  		chk_mptcp_info subflows 2 subflows 2
>  		chk_subflows_total 3 3
>  		chk_mptcp_info add_addr_signal 2 add_addr_accepted 2
> +		# only displayed by iproute2 >=3D 6.5
> +		if mptcp_lib_expect_all_features ||
> +		   ss -N $ns1 -inmHM | grep -q local_addr_used; then
> +			chk_mptcp_info local_addr_used 2 local_addr_used 0
> +		fi
>  		userspace_pm_chk_dump_addr "${ns1}" \
>  			$'id 10 flags signal 10.0.2.1\nid 20 flags signal 10.0.3.1' \
>  			"signal"
> @@ -4172,6 +4177,7 @@ userspace_tests()
>  		chk_rm_nr 1 1 invert
>  		chk_mptcp_info subflows 0 subflows 0
>  		chk_subflows_total 1 1
> +		chk_mptcp_info local_addr_used 0 local_addr_used 0
>  		kill_events_pids
>  		mptcp_lib_kill_group_wait $tests_pid
>  	fi

[Severity: Medium]
Can gating the first local_addr_used check on live ss output hide a kernel
bug and cause false passes?

Because ss omits zero-valued counters, grepping for local_addr_used cannot
distinguish iproute2 < 6.5 from a kernel bug that leaves local_addr_used at
0.  When mptcp_lib_expect_all_features is false, both silently skip the 2:0
check without reporting a skip reason.

The second chk_mptcp_info local_addr_used 0 local_addr_used 0 check also
runs unconditionally.  Since chk_mptcp_info() maps empty ss output to 0, it
reports a false pass on iproute2 < 6.5 even on a kernel that leaks
local_addr_used.

Could both checks share an explicit capability check that reports a skip
reason when unsupported, or use the in-tree mptcp_diag helper instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mptcp-pm-u=
serspace-id0-case-v9-0-b2d3d2611e5b@kernel.org?part=3D14
