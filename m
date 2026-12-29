Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546696;
	b=eXveNfNtoxwwhNBAAHvQb+mWWqUIoakql7fVO42JQISCAxWDZPB7wcoyvCR6tmQQQOqT
	 WfNcrKAfx0NpGZMHOXLwJgdqhOU3yDlmHL4e5V6e1uoeQmKupxT6fDhzWYTSlW21Ia/JP
	 wVqLEksauMd7Fn33vLbxuSO3uCSKBZUe6FRe2UDsY//vg7R1o2CipmiIfKjikm9ktVsF/
	 SiDEAAr27qLlYL4jyrF8kcRMSVkK5WNHSWuboCbExtdBEEBZ6NVMAgBFxSsPv/+5EaZUb
	 csc5+H2KvYqf+8IijWuWlJTl7LpKj5hrx41LWKyF5tkzbsPj/4O7/HpUjaHSBFG1COA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p1Eq8Q0HqK3f366MQn+yMF8W8+3OLLPDsqqvfXf1Nis=;
	b=zXxBNv4gWxo5CU32zvKq9S2/oZd6JHXeWj/0ZqUiKI2GCV+61I7gGqJN3Zec/th63IP+
	 GUJ4EIbGif/wtrY5FQp/BTMXF+5XMZ+WtKWXVqZh0h2JSGr97v7zI/H4WttEkkC5SUY8k
	 0Kyj8DaHYmEUIImosb6qPR1RfYfyqI4H8SHL3LN8bWWcBpkoj8iq7lSERx76b7c46CzGC
	 QyEdkFxLUR74N7IwGaC6liYfC6ArVMZezIGtnc8UGYqWDAJCgs1bwH3i2FZk2gBkt4ldy
	 i2258usetktOnPPr9vCudfAaxeXdUAe5xdp2fMs5/Xci8Mz5M4yEcoxicTo+BKCF45A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+myxvEE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A631606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+myxvEE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D4111F000DA;
	Tue, 29 Dec 2026 12:18:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546696;
	bh=p1Eq8Q0HqK3f366MQn+yMF8W8+3OLLPDsqqvfXf1Nis=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Z+myxvEEt+vRyupNnH1Dm8zPrF7bG3cTEvJyFj/qrgMBwEf76zl84HfgKaEY9Qkjq
	 dqCr3phElQcuY6xIkpnPRafI+bO0XLlsPAxvOp7TkJgp3ak/ATKipUV9zV9EaBuc7y
	 Rgzniuxb8slzuJMoS1e72GGzcpvolQxG3f2JYo3FkuYyJaizY/jG+wcDVETlLbRU3A
	 qmQ/kwdCzeyVaDU+9kks8TGrsODSv+QwOXay4uDAxr8FOm3PhmtDPM2vsALMCMZp8E
	 yj3GYcxRvIw6X3FfzBr69lATg8Sy8bxx5YZo4YAl1N/C3rUG7gFJvJC8m6GW9iQ7qE
	 yEnrEX9dk27FQ==
Message-ID: <sashiko-outbox-291492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v10 14/19] selftests: mptcp: join:
 check userspace PM local addr
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-14-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
 <20261229-mptcp-pm-userspace-id0-case-v10-14-446ff86ebfbd@kernel.org>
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
Date: Tue, 29 Dec 2026 12:18:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests: mptcp: flawed local_addr_used gating in
  userspace_tests()
--

commit 5e47f6ace97dd1955725b68991d35e7c16497496
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

selftests: mptcp: join: check userspace PM local addr

This commit extends two userspace PM subtests in mptcp_join.sh to check
the local_addr_used counter before and after address removal, and to
verify local address entries when subflow creation fails.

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
Can this ss-based gating silently mask a local_addr_used regression and
produce false passes?

ss omits zero-valued MPTCP info counters, so grepping live ss output
cannot distinguish iproute2 < 6.5 from a kernel bug leaving
local_addr_used at 0.  When SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES is
unset, both silently skip the 2:0 check without a skip reason.

The second chk_mptcp_info() call is unguarded, and chk_mptcp_info()
treats empty ss output as 0.  On iproute2 < 6.5, it reports OK even on
an unfixed kernel where local_addr_used stayed non-zero after removal.

Could both checks use the in-tree mptcp_diag helper instead, or share an
independent capability check that reports an explicit skip reason?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-mptcp-pm-u=
serspace-id0-case-v10-0-446ff86ebfbd@kernel.org?part=3D14
