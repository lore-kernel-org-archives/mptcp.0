Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617350;
	b=cnTwivGtdS55jNDuDsvXeeJ4ig3aBew7QedcO1mwMWm5cCmg0gorRSipLOALMKGCbYx/
	 IPkqz2f7KQkYycqLCG2/MMkIexjDF3/UGQtMY/FWUeIt3Lls/aikS7AVbfAeWtoKm3WyH
	 aVe7nlHTN1eKsw59q9wYU62s08leduIeuHFQxkc8IoaVJ6sJgwnfwfCrK2HCVY4f7I2V8
	 WOD4N6CkFRNlevDvWGhSPmM8QkFRjMOQ0/+8ghrEtxkXUW99zuIQsPfdZSBe9xE88XdnL
	 M1o7dorRGbsV23BRGwrQ9yF6CD9sA5zh7rxqyZBOdEZqi4MH9ANzbHZd07scQj9SOvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617350;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CFvGcGdYu5X0CQPtshxyMCSMdboDmbKk8CtizcAfXs8=;
	b=VD2kmfl5czAiM0bx2Osj7/8wJJgli4JJhTipkCf4MKdgoMDW36f0YShmM7J81wJZbveb
	 j64C08IvoL/4tW7pGrc2CoY4KjyRyF4b7QTn/f91SnoTX2qQ1fwahAL+wNUjBUM3kVYkI
	 E7bwRvtQyb54+t7zNBw7iVsWyBVqL79JgsgwBh2dUMpdsbAtmcNR2rcBA1XMuPqrvkElo
	 j0lmjoW5lhuPpNai4dtcfOo8N66b43I2ambzdi+9tC7gNAZdqFNvVn8dseOTiuy/rlIiA
	 MtFMGZO7fk9I6Bc/aDRQXcXeGy59w4mSCnp+UtmwaK8k60PchN4eTc0DCRX7qYngPqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lq5zKgtv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74395606A32D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 18:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lq5zKgtv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1DF31F000D9;
	Fri, 18 Dec 2026 18:09:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617350;
	bh=CFvGcGdYu5X0CQPtshxyMCSMdboDmbKk8CtizcAfXs8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Lq5zKgtvshCWZI5iLY6pTK5wk1Cw7Siz35XZaiMV1MI+WRv5Cai8Z5+K1DdN+XpYt
	 ijGQ8XbZIx/p2R217yWkrW5qbEneYUcFRTQSw/92vkeiKVzbpl7dnC700SEYQQZuxX
	 NxSdkLKy79aXO5LcvwX5Er1XXm+N/fr3daV11qa8rvVv3VoMbiCKenO4NSgtqNCy4x
	 UfnPu/QvvI5ze3JBnPZoNDMCP6Dye7lO6pOdzNTVf0CHLqhW9GGODpLevXNb5rqdX6
	 YcUsBUl1Sbkf4ddU1MfEOd/ojw+YswJW1joq6bNzO6eI89T3Js+blkejYCdU+FfbU6
	 Fh/3RcoAEMP3g==
Message-ID: <sashiko-outbox-278343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v6 08/15] selftests: mptcp: join:
 fix userspace_pm_rm_addr helper
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-8-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
 <20261218-mptcp-pm-userspace-id0-case-v6-8-97023dab5c3e@kernel.org>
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
Date: Fri, 18 Dec 2026 18:09:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: mptcp: race after peer wait in userspace_pm_rm_addr()
--

commit aecd1b1c365b2eac82e3d314b81dc714d6ec2cdc
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

selftests: mptcp: join: fix userspace_pm_rm_addr helper

This patch changes userspace_pm_rm_addr() to poll the peer namespace's
RmAddr counter instead of the sender's, avoiding a full timeout on every
call.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/test=
ing/selftests/net/mptcp/mptcp_join.sh
> index 165265b628f7b..938a899858f61 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> @@ -3870,15 +3870,19 @@ userspace_pm_add_addr()
>  userspace_pm_rm_addr()
>  {
>  	local evts=3D$evts_ns1
> +	local peer=3D$ns2
>  	local tk
>  	local cnt
> =20
> -	[ "$1" =3D=3D "$ns2" ] && evts=3D$evts_ns2
> +	if [ "$1" =3D=3D "$ns2" ]; then
> +		evts=3D$evts_ns2
> +		peer=3D$ns1
> +	fi
>  	tk=3D$(mptcp_lib_evts_get_info token "$evts")
> =20
> -	cnt=3D$(rm_addr_count ${1})
> +	cnt=3D$(rm_addr_count ${peer})
>  	ip netns exec $1 ./pm_nl_ctl rem token $tk id $2
> -	wait_rm_addr $1 "${cnt}"
> +	wait_rm_addr ${peer} "${cnt}"
>  }

[Severity: Low]
Can returning as soon as the peer increments MPTcpExtRmAddr race with
sender-side subflow teardown in userspace_tests()?

Previously, polling the sender always hit the 1-second timeout in
wait_rm_addr(), masking sender-side teardown latency.  Now wait_rm_addr()
can return right after the peer queues the FIN and increments
MPTCP_MIB_RMADDR, before the sender processes the FIN or drains its queue:

mptcp_join.sh (ns1)               ns2
userspace_pm_rm_addr $ns1 20
  pm_nl_ctl rem ...
                                  mptcp_pm_rm_addr_or_subflow()
                                    mptcp_subflow_shutdown() (queues FIN)
                                    mptcp_close_ssk()
                                    __MPTCP_INC_STATS(..., RMADDR)
  wait_rm_addr $ns2 (returns)
chk_mptcp_info subflows 0 ...     <-- sees stale extra_subflows on ns1
  (ns1 receives FIN)
  subflow_sched_work_if_closed()
  mptcp_worker -> mptcp_close_ssk()
    pm->extra_subflows--

Because userspace_tests() immediately runs one-shot ss checks
(chk_mptcp_info and chk_subflows_total) on both namespaces, ns1 can still
report stale subflow counts and cause intermittent test failures.

Waiting for MPTCP_LIB_EVENT_SUB_CLOSED on the sender side before those
checks would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-mptcp-pm-u=
serspace-id0-case-v6-0-97023dab5c3e@kernel.org?part=3D8
