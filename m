Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102339;
	b=IdPiC7CciLLsDnciNUFWoF/maXIYgr2tqDu0zX9NT5czmbQbWx8YtWzoEYkgn4qmtFkw
	 /Ti1PCMqw/Utr1LfMe1EwBPmboCLCGWs1ZWUiZcGoBeymM9PvvSQpmNrXbLbEFx1PTBGh
	 sjwficJ/sq/enao+9onVcARTMfFMlaphy5kylG0vR9wQ/11EnL08Uwx7kumlDJx0VaZph
	 blUEz99yRkRbNoXDlV0BEwM8VKJkPsSHoXm/tu/wxGDoAE3FiblzfCYEwAlKeqSTpTJY9
	 KQ6C9Gzo+ZQ1N/jD9i5MfqBEmW8qSDPFqINE51v2hWDYevan1S+1UNimocjPPWV+JYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102339;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=18CX7Z9ahwtSZ9cS/e4API/gAtNpNlGlwoBwR4mMwdM=;
	b=EthSQ2GlHmVBE29kGonsPlddpmC9qR7lHzAH+n18kXxstiBa8DUekH4LVHS4linquloG
	 xr/WUgTIy1yf40kdVCuuzJP4LgZaVETk51uV5zKp8QnNUEM1av6HFjquJbpb0A8+8xd/c
	 DMVNfosB2wI6V8aKSSKWmdFqhyIsE2idUJUYrx1i8PqJ23qCLlb4ddDmeSKtG9w+EZjnw
	 /Xl4uNKAAi9wFHt5PEnAwHndByiAla/CfTroblwVItvj2RvKpRaF7MzhWPId+oQ5FLtTl
	 R0DHtV74a1q7WjkJEwlGjILb/PBtUpQbEkgA0J1KtQ1Fiy/Cd+YEM8++HldxakEmofw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1EKqunj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767B2606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 08:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1EKqunj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31BFC1F000D9;
	Thu, 24 Dec 2026 08:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798102339;
	bh=18CX7Z9ahwtSZ9cS/e4API/gAtNpNlGlwoBwR4mMwdM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=R1EKqunjta3Gn9qDaWsBje2MQDQxv+Uk/kzU5KZGHhQvihYacevQOEty4deCHfbXg
	 8ch1O94vKjdanrTm7vw9PMNBIu1g67w546dkT3Qj8W9tCK9ZtPnBI2U6/8rV7GBKWu
	 fvO+sUWucpzMEfXQoUXDBh3PUTEM0ZDhaqt+fEqoKUwzAXsD9g0kMldfeQJBHI3x2J
	 mQD2X7teqp4goT5ntn2k4RluPn49o0gIIgB3/+0I3pEwH8GnkI7Wdy11P9Wp6qrI7O
	 LGC6ukegKacZ1aEivxSU38I6LQusutGyN79rJxZtm/FPkYJYO/3A+zbTEs2vwjJQWf
	 nRV+HTqa8zc8g==
Message-ID: <sashiko-outbox-287081@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v10 1/2] mptcp: sched: add subflow avoid flag
 for BPF schedulers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kalpan Jani" <kalpan.jani@mpiricsoftware.com>, mptcp@lists.linux.dev
In-Reply-To: <20261224083732.3480622-2-kalpan.jani@mpiricsoftware.com>
References: <20261224083732.3480622-1-kalpan.jani@mpiricsoftware.com>
 <20261224083732.3480622-2-kalpan.jani@mpiricsoftware.com>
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
Date: Thu, 24 Dec 2026 08:52:18 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] mptcp: sched avoid flag overrides BPF schedulers and locks
  broken UAPI
- [Medium] mptcp: mptcp_sched_get_send/retrans() swallow non-zero
  scheduler errors
- [Medium] mptcp: AVOIDED_ONLY fallback bypasses and overrides custom
  BPF schedulers
- [Medium] mptcp: redundant subflow scans and double scheduling in
  mptcp_sched_get_*()
- [Low] mptcp: u32 avoid arg in mptcp_subflow_set_avoid() and duplicated
  sched logic
--

commit 702e73b5a51f7cd91b63bb8ac24c9de9fe8fa2c8
Author: Kalpan Jani <kalpan.jani@mpiricsoftware.com>

mptcp: sched: add subflow avoid flag for BPF schedulers

This commit adds an avoid flag to mptcp_subflow_context, exposes it
through MPTCP diagnostics and a BPF kfunc, and updates the default and
core MPTCP scheduling paths to prefer non-avoided subflows when
available.

> diff --git a/net/mptcp/bpf.c b/net/mptcp/bpf.c
> index 74648ca1e99b5..6fcd2bb5e6bdd 100644
> --- a/net/mptcp/bpf.c
> +++ b/net/mptcp/bpf.c
> @@ -312,6 +312,7 @@ BTF_KFUNCS_START(bpf_mptcp_common_kfunc_ids)
>  BTF_ID_FLAGS(func, bpf_mptcp_subflow_ctx, KF_RET_NULL)
>  BTF_ID_FLAGS(func, bpf_mptcp_subflow_tcp_sock, KF_RET_NULL)
>  BTF_ID_FLAGS(func, mptcp_subflow_set_scheduled)
> +BTF_ID_FLAGS(func, mptcp_subflow_set_avoid)
>  BTF_ID_FLAGS(func, mptcp_subflow_active)
>  BTF_ID_FLAGS(func, mptcp_set_timeout)
>  BTF_ID_FLAGS(func, mptcp_wnd_end)

[Severity: High]
Can default-scheduler sockets ever reach the new avoid logic, and does
this kfunc contract conflict with custom BPF schedulers?

bpf_mptcp_common_kfunc_filter() restricts mptcp_subflow_set_avoid() to
bpf_mptcp_sched_ops programs, and no other path sets subflow->avoid.
Because msk->sched is fixed at socket init, default-scheduler sockets
never set avoid and never reach the new default-scheduler avoid paths.

Meanwhile, mptcp_sched_get_send() and mptcp_sched_get_retrans() override
custom BPF schedulers with the default scheduler when only avoided
subflows are picked, and mptcp_sched_get_subflow_state() unschedules
avoided subflows from mixed selections.

Adding MPTCP_SUBFLOW_FLAG_AVOID in include/uapi/linux/mptcp.h permanently
commits to a UAPI flag while this kernel/BPF ownership contract is
contradictory.

[ ... ]

> diff --git a/net/mptcp/sched.c b/net/mptcp/sched.c
> index 1e59072d478c9..bc991321dafd3 100644
> --- a/net/mptcp/sched.c
> +++ b/net/mptcp/sched.c
> @@ -165,13 +165,68 @@ void mptcp_subflow_set_scheduled(struct mptcp_subfl=
ow_context *subflow,
>  	WRITE_ONCE(subflow->scheduled, scheduled);
>  }
> =20
> -int mptcp_sched_get_send(struct mptcp_sock *msk)
> +__bpf_kfunc void mptcp_subflow_set_avoid(struct mptcp_subflow_context *s=
ubflow,
> +					 u32 avoid)
> +{
> +	WRITE_ONCE(subflow->avoid, !!avoid);
> +}

[Severity: Low]
Should mptcp_subflow_set_avoid() take a bool parameter instead of u32 to
match mptcp_subflow_set_scheduled() right above it?  Its declaration in
net/mptcp/protocol.h is also placed separately from
mptcp_subflow_set_scheduled().

Also, mptcp_sched_get_send() and mptcp_sched_get_retrans() below
duplicate the same pre-check, post-check, and
MPTCP_SCHED_SUBFLOW_AVOIDED_ONLY fallback state machine, which could be
shared in a helper.

[ ... ]

> @@ -182,34 +237,82 @@ int mptcp_sched_get_send(struct mptcp_sock *msk)
>  		return -EINVAL;
>  	}
> =20
> -	mptcp_for_each_subflow(msk, subflow) {
> -		if (READ_ONCE(subflow->scheduled))
> -			return 0;
> +	state =3D mptcp_sched_get_subflow_state(msk);
> +	if (state =3D=3D MPTCP_SCHED_SUBFLOW_ELIGIBLE)
> +		return 0;
> +
> +	if (state =3D=3D MPTCP_SCHED_SUBFLOW_AVOIDED_ONLY) {
> +		mptcp_sched_clear_scheduled(msk);
> +		return mptcp_sched_default_get_send(msk);
>  	}

[Severity: Medium]
Does returning mptcp_sched_default_get_send() here bypass the configured
BPF scheduler whenever a pre-scheduled subflow is avoided?

__mptcp_subflow_push_pending() leaves subflow->scheduled set when
delegating sends via MPTCP_DELEGATE_SEND.  If that subflow is avoided,
both mptcp_sched_get_send() and mptcp_sched_get_retrans() clear it and
jump straight to the default scheduler without invoking msk->sched.

The post-dispatch MPTCP_SCHED_SUBFLOW_AVOIDED_ONLY fallback below also
discards a BPF scheduler's avoided pick.  If a non-avoided subflow has no
free send memory, mptcp_subflow_get_send() selects it and returns NULL
(-EINVAL), stalling sends on a ready avoided subflow.

Overriding the BPF selection also breaks multi-subflow and stateful BPF
schedulers (for example updating avg_pacing_rate and snd_burst twice) and
can turn a valid retransmission pick into -EINVAL.

>  	if (msk->sched =3D=3D &mptcp_sched_default || !msk->sched)
> +		err =3D mptcp_sched_default_get_send(msk);
> +	else
> +		err =3D msk->sched->get_send(msk);
> +
> +	state =3D mptcp_sched_get_subflow_state(msk);
> +	if (state =3D=3D MPTCP_SCHED_SUBFLOW_ELIGIBLE)
> +		return 0;

[Severity: Medium]
Can this swallow a non-zero error returned by msk->sched->get_send()?

If a BPF scheduler marks a non-avoided subflow scheduled and then returns
a negative errno, state is MPTCP_SCHED_SUBFLOW_ELIGIBLE and this returns
0 without checking err, so callers transmit on the rejected subflow.

mptcp_sched_get_retrans() has the same regression.  Checking err and
clearing scheduled flags before inspecting state fixes both.

> +	if (state =3D=3D MPTCP_SCHED_SUBFLOW_AVOIDED_ONLY) {
> +		if (err) {
> +			mptcp_sched_clear_scheduled(msk);
> +			return err;
> +		}
> +
> +		if (msk->sched =3D=3D &mptcp_sched_default || !msk->sched)
> +			return 0;
> +
> +		mptcp_sched_clear_scheduled(msk);
>  		return mptcp_sched_default_get_send(msk);
> -	return msk->sched->get_send(msk);
> +	}
> +
> +	return err;

[Severity: Medium]
Does the default-scheduler fast path now do a redundant conn_list walk on
every transmit burst and retransmission?

For the default scheduler, mptcp_sched_default_get_send() already honors
subflow->avoid, so the post-call mptcp_sched_get_subflow_state() is a
no-op.  Returning directly avoids an extra conn_list walk on every
__mptcp_push_pending() burst (and similarly in mptcp_sched_get_retrans()).

On the BPF avoided-fallback path, full scans in
mptcp_sched_get_subflow_state(), mptcp_sched_clear_scheduled(), and
re-running the default scheduler (including per-subflow div_u64()
calculations) add up to five conn_list walks per burst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224083732.3480=
622-1-kalpan.jani@mpiricsoftware.com?part=3D1
