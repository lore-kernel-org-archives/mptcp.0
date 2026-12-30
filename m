Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657367;
	b=FKhEtVlRcTjWfZ9Ca5GXGx2D0BaEdz1eDc76Q+F6zm7ddsIP7Ofa7saCPaUedrZQB2gp
	 hLIA3evBwoA8AKfS/8ICKXczHSnQ17Z8q/BnegT47wFd6TbhyfnXK0l8UxnD+iQ6OX2WP
	 O1HkFtvyA0uoIvhUn/RXi8UIBxqe3YqBJvl6pRrmC+CsAIv7MytMcYEzwUAAZGyJdOWpa
	 zavTbQ8GH5QOuL4GDwUiTHZ4+DABA5t3mybQ8dH46Yb5Vlt4pcbc1H3VmU1/u+p/+jQpQ
	 eIg5VTxqpmHnmovlVfsU8lVfFlf8gO5th8jihJ7ZFmN8F29KSZ4J64fpXsrYxROS90Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A/mUsR17rPs+aHpdvU3GrQYcSvzrMQOcAd0hfSMjJRo=;
	b=zjR76DedV6RHkOBsAN3IXjA8N/+P52Ry6KTfLRH+0FwWfCDhyEuKdP+5Ob06ye7O5P6V
	 GBRuY5Hm1+7ibiCIortCf465O32i5c+cWqcgr61OFr23ycSSBUw4r17XKd2RQgqzGu00u
	 I9DY1yOXXX8O6Rx2g20Fhe8StIfaphOPzwPA6hCGbxXL8f931AlKu0xn8AsqHuZxKS858
	 ud32KGzyTYZ9cdAsWHeY+7RIAO2m0HfoXs7tlICzsOdQGaZh9+vAiWQwY+olsJaYiDBVN
	 dHdDKuMrB1Q6qc0wOcQEaghn0g+J1aqX58knwAutlJgqubUVYhe67YLTgsg/WlAh3xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4zK7quR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E52606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 19:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4zK7quR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0CA1F000DB;
	Wed, 30 Dec 2026 19:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657366;
	bh=A/mUsR17rPs+aHpdvU3GrQYcSvzrMQOcAd0hfSMjJRo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=A4zK7quRrXJm0DDbT7OFoqQHuGk5Y732jlA1i5OHXcIGrQvbD+PZqnIePaRCtgT07
	 aX6zi2PSY9gtRxgTvZ8ySG1ChqTng8rTLp0fiYAATH+AJBiH3M8pdy7cG5P4Ok5ZC6
	 8x565xuBdOBI0KHYGBTKqTJEF36GCkZVVlpqx6AN6SUids3YZrpYHQtFm/kbelbQj2
	 t2aQEYUh7yib1r6RlJw98QEMyzBW44yn9772PC8CdA2CKq6AtOC+Bm7ZKj7qtrNppM
	 EBqf8NOSR/jVQ5F7xRF+et9TgM4gDHk0wN8rxgylLtWdgpwPQB4/i6bVN1G+LYoWyC
	 qYJUS0SErNF2g==
Message-ID: <sashiko-outbox-293233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v11 16/21] selftests: mptcp: join:
 check userspace PM local addr
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-16-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
 <20261230-mptcp-pm-userspace-id0-case-v11-16-22f201fcdea3@kernel.org>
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
Date: Wed, 30 Dec 2026 19:02:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests: mptcp: flawed local_addr_used gating in
  userspace_tests()
--

commit 904d3e2ed94c4db880b376ebe1259d99dbfcddaf
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

selftests: mptcp: join: check userspace PM local addr

This commit extends the userspace PM selftests in mptcp_join.sh to check
the local_addr_used counter before and after address removal, and to
verify local address list handling when subflow creation fails.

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
Can probing ss output for local_addr_used silently skip this check and mask
regressions?

ss omits zero-valued counters, so when SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATU=
RES
is unset, grep -q local_addr_used cannot tell iproute2 < 6.5 apart from a
kernel bug that leaves local_addr_used at 0.  In either case the 2:0 check =
is
silently skipped without reporting a skip reason.

The second chk_mptcp_info local_addr_used 0 local_addr_used 0 check also ru=
ns
unconditionally.  Because chk_mptcp_info() maps missing ss output to 0, it
reports OK on iproute2 < 6.5 even if local_addr_used leaked after address
removal.

Using the in-tree mptcp_diag helper (which always prints local_addr_used) or
gating both checks on an explicit iproute2 capability check with a skip rea=
son
would avoid silent skips and false passes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mptcp-pm-u=
serspace-id0-case-v11-0-22f201fcdea3@kernel.org?part=3D16
