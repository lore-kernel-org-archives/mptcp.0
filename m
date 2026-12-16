Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421694;
	b=l+LdvGjjo3uDYDuxFHMdXFZH9mIfNrhNb184z1ck0RlbPOWfZkv/KhvhzFHXyq+E1zxd
	 OAlYLXdthRsCUdGGCgXB+7bXTE8N2/aueh0VTNs6umOomHYbEkeQlnhgDj6/fTPoEsE+F
	 v1oFWik1YBog8WEEWLN289PzYjOZ9mWIYi1NAVbP4KCTNGaWMW/ytGe6nFipyV5gTyTCu
	 fClCiWExEm1yyBxO7DGMWFO5Xv1FfbEJqU4fVUTB7lJwMJBbaGMl9zcB9+wjmnn3uPN0r
	 5CsTI/JhnysrV0Kl61VI/61meiTQVmoYeuFWDzNYvYqv7BlAl1RzNplYmIgr8qHeXqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421694;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9S71G2tE1yrnkGUweFN5+lARLrI1MB+2Ve6Guc+FNgU=;
	b=NHp2uqdfBMkFa6SDowoYvB3CgQWhjA9gR+sJcWZyEGBYcMaB2W4kNs4jpEtSAPY+F5fF
	 J8ELZay9/+6n+6yjyewkrd8iTyfGs9AevPheOBbtdiBTUyyuYlrf1y3wLSKJysj1DY3wS
	 ZhZ5t7/b96TUMlcH80ImwSs+WtNL1R1IDwxfeO/TDBRmm9bxj+LB2Btzk1xEysi6ttCYC
	 hqdknmhrYUftciKpKqZkjnT0aZKWbYAX1XIGjTuNJsDv1OLz5ygevx1hDwx2W0m/DSVyJ
	 oc+VisYoe0Y5JvIxUEdb2g/jTb0f1m+tt6NDP7mo3NmqGf4B0HauDenAugBrUeIW13g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8B5AN07;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0452606A320
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8B5AN07
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 413A91F00936;
	Wed, 16 Dec 2026 11:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421694;
	bh=9S71G2tE1yrnkGUweFN5+lARLrI1MB+2Ve6Guc+FNgU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=J8B5AN07OPpt6DRlYZmT4h3k/Kzl9z5E64TfZ7QDDI2q2Qmt3hAGMbULYBz4ydlNP
	 TJ4I6DGJRb7fdaTh0nEbRkfFGV8ueGrSsZyNJm9mEdBpV9UA/YuolH8bLATy5Fdqjx
	 6RxuoChkrlTxD5+Echw2H+HjkYGlUvS8xV96+UPLbNAISdTodgLY/Ng5Qh5GQKti3f
	 e8sZPJl6iCDM6bwSKXezLUpNcBEqpNuPv7tddI0RVF+XoYdCDHUPJ5jLRkyDB48bik
	 7ifNpSj3a++yIV6Wg61rQqwV1b7TBwyS9qmu9CyMkygND5kBbOoJJBD5BO36aElVpT
	 PDxs+Z032O10w==
Message-ID: <sashiko-outbox-272925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v5 08/12] selftests: mptcp: join:
 fix userspace_pm_rm_addr helper
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-8-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
 <20261216-mptcp-pm-userspace-id0-case-v5-8-df1a58dd66f9@kernel.org>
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
Date: Wed, 16 Dec 2026 11:48:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: mptcp: race after peer RmAddr wait in
  userspace_pm_rm_addr()
--

commit d14a0d9eeeec73165b2150a899b72aa566a5d116
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

selftests: mptcp: join: fix userspace_pm_rm_addr helper

This commit changes userspace_pm_rm_addr() to poll the MPTcpExtRmAddr
counter on the peer namespace instead of the sender namespace.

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

[Severity: Low]
Can returning as soon as the peer increments MPTcpExtRmAddr expose a race
with sender-side subflow teardown in userspace_tests()?

Previously, wait_rm_addr polled the sender namespace and always slept for
the full 1-second timeout, hiding teardown latency on ns1.  With this
change, mptcp_pm_rm_addr_or_subflow() on ns2 increments MPTCP_MIB_RMADDR
immediately after queuing the subflow FIN, before ns1 receives the FIN and
completes asynchronous cleanup in mptcp_worker():

test script / ns2                     ns1
-----------------                     ---
userspace_pm_rm_addr $ns1 20
  pm_nl_ctl rem ...
  mptcp_pm_rm_addr_or_subflow()
    mptcp_close_ssk() (queues FIN)
    __MPTCP_INC_STATS(MPTCP_MIB_RMADDR)
  wait_rm_addr $ns2 -> returns
chk_mptcp_info subflows 0 ...         <-- reads stale subflows=3D1 on ns1
                                      receives FIN -> TCP_CLOSE_WAIT
                                      subflow_sched_work_if_closed()
                                      mptcp_worker()
                                        mptcp_close_ssk()
                                          mptcp_pm_subflow_check_next()
                                            extra_subflows--

Callers in userspace_tests() immediately run single-shot ss checks via
chk_mptcp_info and chk_subflows_total on both namespaces, so under load or
on slower debug kernels they can observe stale subflows or subflows_total
counts on ns1 and fail intermittently.  Waiting for
MPTCP_LIB_EVENT_SUB_CLOSED on the sender namespace after
userspace_pm_rm_addr() would close the window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-mptcp-pm-u=
serspace-id0-case-v5-0-df1a58dd66f9@kernel.org?part=3D8
