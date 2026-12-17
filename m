Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797502208;
	b=wmG/TKdZLXRdScnDr0f5jVl/tQzs17X27h1xf4Q504JSW1JWgaB/Z6wShk4g7yJvDjeQ
	 ZhK14+y6x8UZ7f6rcIO0xqqzeDnglN08y1pRjOwSatf2fRjpJweDo11rh8H9UApMD++UG
	 5716of2nJixE7Lc/FRQnecJp0zduUz8/Xo1EW6rdL4VvCQvHFIMbe1/DShdzugMZB9hO/
	 EO/1W+bHXm9CknwSvGrGvbCwNJorpkCK0otmJLGNhHfOa8NdkwLrF59Jo5vb6awJYvtqH
	 RIyur6h++oqWBUsHpzRVJ26RMCi4bf0ZDVN/4ZxpzS00ZHRzxImbf6LJfSAHsbutOIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
	b=mjr2fGrTglCaMuUjDYl1OWw0vwPQ6C7QeIwdW3XG5rbs5l7ZMQga7AtBtasYkkq+/+c1
	 trJ6+echw4nTYyyqZ+wjCOom5TReNADYixN4wU1H9C4e75fnTE4EYdMfNjwojRjcEh+1H
	 Mcsk/5Z1+QPDvUo87vlT0C64B9ewf9e4o87bF/Q/AtY+T+NUygZUwcw/fpPb0YtojyXR7
	 U9+amoD8kaKyRUhqyrXYE0ErRoz+RF3TEk8r+iIR1MbGzo8ZQHBxYFXatp5zBVNWB51HA
	 wNYuOYPCg2/MKoNP0UsUkQ10cPmwmvqHRA5jgJSx4DfKxGPx4V9z1xT4Gz3PBB/yjDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vNV89c2N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27534606A693
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 10:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27534606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vNV89c2N
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b7bec38038so4967067b3.3
        for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 02:10:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797502207; cv=none;
        d=google.com; s=arc-20260327;
        b=Jp2Z6OtlULVkHFflUVNLpeKSqvlwvO33NjsNxPY/HIEJzQGlFK9Exdt66zt3A9iNsQ
         0HZEp/XQ3fp8vQZBbz3ChiuekcrUwvdU3OG0DyKYXVwa7xTkeG2CcJppYh1gSF7GLXEy
         fV5/o4zt37TIa4yfkJoP0TXY1xynTp01xOF811VAgnvtdnaP2hk4270SZ0qgE2AidKQ8
         qH1oxChp9HZYB+g5n15kSswDSyi7Fht+CaXNj0q0tbTHyfc5HW5VSsGHYmIrk1wiUsZZ
         A0Z00iEdnHTKqtlIptIzBpXMIxRA14xNopgsQVU9+bfqarv+ZkFzW/rXFvBDZNuIjljW
         oG3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
        fh=eD2Ddip/BVdPsYupbBnhoyEEGQVQ9MRTmqc2/0KtwDM=;
        b=lhcDGWT5TnHinak4cg+PNqVm7GqOUZLrrjgrfygbJR1dKhEA6GPLLK4ZzXBXKS4Y+B
         sh0Rj0mLhcGInPKkDxyx0u3tEO5RtTNriFzOnUddtMk3uCvFbRc+t4YcfTrOzyPUKM1r
         gNsvV1dclv37XYkv4Kns1t2sUG32dQuS41fRYGazB+qPY9WNsIsdH0v4TIC3qVEYQ5MM
         DQNn4vkEelRvUPH+GjMOcmrDSz+VhLflTSY+3a1ZB7oJZSHW3u1F9h719HH2IhB09Bjr
         EHF0a3G0SWcCAmR1p6fncrZpAYHGIhHv06KRKV77OK8zc5mr3+lg3Y0PJamZm6Sk2uiQ
         CZsw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502207; x=1798107007; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
        b=vNV89c2NuZoJ5mtB7nyxBmxNCvVmUXZisT3JgT4279c4bbpw3/o9Lzf/iHbnEqJGP/
         TE0raqLNltBYEWCDKmJcVkLSzJannY8BPSZ39wlWRwWvvU3bmgQ4+ORLpp00IyW587JA
         AtUak7AjxBAEWI4UBaZry6cJKG7gV48w88klzd9l5P0sFIl7YHFG2eCHSsR85FUqSeVM
         0ZKs7B2r+Q98rjPPlYA4p6bDKPxu3A70PGkMvzPusr8w5cB7Bls+4ZYyHWk/qz0PghhT
         2MlZ8OX/uIcShjS7kAXV/Hd8sRfOR2o/p3YT8ez4A1fbQHPAg3Opt2exZtPnpS3ZBJ1S
         O8Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502207; x=1798107007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
        b=Cg/w5PyKLmzh2pIO3hvTXYIaXR6U9vpPpjCzsFZk3MJqvCbi7Murb2Jxs7FBbNtipn
         JkKmnT7cZDXhj83sJyPH7nqj8fBFH9PBhxJ0h6uQa6jYIK3EBCdmGtCoioCAXYdoUrWM
         HAsjvqIbqKVl/YIOgS4ai4ZLeX9A5pDnCEQ7pBLBg7fIsDzcKXaPF2qCiolD1jZHQowy
         i5KWhP79RHB4E/dIbmmD0C9T0To6ultHABkhwh6m7HGLnlX3cAGRkQnGDudAtTI0AERJ
         ed33OPK6vYDkwur9mH7C6wEqFnUf9BzNo8As2RiE3u9xbPBRIG7dQP0FJki9MaPrAuLO
         wacA==
X-Forwarded-Encrypted: i=1; AL+hErHJa9qfS8zZ4qEHe0ZDYBO6AyZLUZ8a2OBpw6ZpfooUDxHQ6EfoiCX+jTLEfwmoDQjRvKmrAw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEUZXzA1Bh7mfjLA6nwtbHJYpxV60UQxZjoGN113nv0uPAr2FiE
	B9oXlACnK1Wfe5kKVPi4Wq5wUZskyhF14AfyCLUJnAY5KXRevaMxQoXq54MSjIc8GgeR+gi6FEg
	kcMlEwT3frw07kIBlieIGLbo7l6Ao+CU=
X-Gm-Gg: AZFdTZeZyhPwlwrNlJY+dUIeItO9LVJGzQ9/lYj6Xkr6EuI6m7ovLLTwaak/Obw9zIn
	bVFHHXEbfGP7TNCovA32EryaBanOZn7vWlMENb6UOwI19OgfxrpeFU/0fDwFvXY/AmRBw9micVW
	FmRsNOakBYPCkOTlSbtp1tTxplDZ7EaHX3+BLpZ7kYotc4Of7CxaSw3KdMJyn4wlDr5+RZuHYaH
	aWu8ZimIk0eaFlyuuWXlVaXrY8SoZRlPmUYUr7ok/VCGNeQYYK1KBgf3PLe5Gx/sOzO+DRqxgB/
	Jb7rEgRulGAKbpOxgSy8bJfwqzZxCigXnfjAm1aTV8YLFqTVayUCEAJdRoQ98Oz0rzjhT4SH8bo
	/rMh2fdeuljcsxNk0YNndrLp1uu3443MDiliIeDrHQj18FVM+KALrF3sJvf0dVS6UdK43Gu3zgl
	MsbwPGLZ8CpgCy/0VxBQZGwsScj2KFHGEzozKv
X-Received: by 2002:a05:690c:e3e2:b0:8b4:deb1:4b19 with SMTP id
 00721157ae682-8b7d88cfb15mr4296457b3.7.1797502206897; Thu, 17 Dec 2026
 02:10:06 -0800 (PST)
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207171102.3101477-1-bestswngs@gmail.com> <179683635216.3148.3502435503695202801@kernel.org>
 <willemb.2173878dbfddf@google.com> <CANgPUi19__NT_bkjWhDvHEcoxyNSf3529uoMjAGEdp9iW7bOCQ@mail.gmail.com>
 <CAAVpQUC_7Rcv+B5Z46aa-T+DB0ZhXcXM=fyv3U-aRTJmX8ws2Q@mail.gmail.com>
In-Reply-To: <CAAVpQUC_7Rcv+B5Z46aa-T+DB0ZhXcXM=fyv3U-aRTJmX8ws2Q@mail.gmail.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 17 Dec 2026 18:09:29 +0800
X-Gm-Features: Aa3M54pMsTnZ1MN4GIrw9jhXAmVYCOrllEsJSzrIavm7eiha-FtugwNVryNh22o
Message-ID: <CANgPUi2uD9SnDWVg5d7=PL7FO0nBBr7yWkZm5tT5HeBt63wPtA@mail.gmail.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Willem de Bruijn <willemb@google.com>, netdev-bot+sashiko@kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org, 
	geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org, 
	bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:42=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google.co=
m> wrote:
>
> On Mon, Dec 14, 2026 at 8:35=E2=80=AFPM Weiming Shi <bestswngs@gmail.com>=
 wrote:
> >
> > On Tue, Dec 15, 2026 at 10:02=E2=80=AFAM Willem de Bruijn <willemb@goog=
le.com> wrote:
> > >
> > > netdev-bot+sashiko@ wrote:
> > > > Thank you for your contribution! Sashiko AI review found 1 potentia=
l
> > > > issue(s) to consider.
> > > >
> > > > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> > > >
> > > > If you believe none of the issues are legitimate, please reply to e=
ach
> > > > issue of Medium severity or higher and explain why the AI is wrong.
> > > > If any of them are legitimate and you plan to respin, please let pa=
tchwork
> > > > know by including "pw-bot: cr" as a separate line at the end of you=
r reply
> > > > (one such reply per series is enough).
> > > >
> > > > - [High] The patch moves only the lsm/sk_clone_security call site.
> > > >
> > > > --
> > > >
> > > > net: move security_sk_clone() out of sock_copy()
> > > >
> > > > This patch takes the security_sk_clone() call out of sock_copy(). T=
he
> > > > call now happens once the new socket is initialized, in
> > > > inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock().=
 The
> > > > goal is to stop a BPF LSM program from creating sk storage on a
> > > > half-initialized clone, because sk_clone() later orphans that stora=
ge.
> > > >
> > > > > diff --git a/net/core/sock.c b/net/core/sock.c
> > > > > index 5ed63d2d8976f..71096e2700317 100644
> > > > > --- a/net/core/sock.c
> > > > > +++ b/net/core/sock.c
> > > > > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, con=
st struct sock *osk)
> > > > >
> > > > >  #ifdef CONFIG_SECURITY_NETWORK
> > > > >     nsk->sk_security =3D sptr;
> > > > > -   security_sk_clone(osk, nsk);
> > > > >  #endif
> > > > >  }
> > > >
> > > > [Severity: High]
> > > > This moves the sk_clone_security hook. Can the same use-after-free =
still
> > > > be reached through lsm/sk_alloc_security on the clone path?
> > >
> > > Please respond to or address the sashiko finding.
> >
> > Sorry for the late reply.
> >
> > In v2, Kuniyuki suggested dropping the sk_prot_alloc() changes and
> > blocking bpf_sk_storage_get() from those hooks in the verifier instead:
> > https://lore.kernel.org/netdev/CAAVpQUDdvhwZDaji2e8HgeBzC9Gwp0Gjs0g0nPj=
hpUkFV0=3D1QQ@mail.gmail.com/
>
> Sorry, but I meant to forbid both _clone() and _alloc() hook"s" ;)
>
> Since sk_storage_get() has never worked on the hooks, no reason
> to support it unless there arises a real use case.
>
> >
> > sk_alloc_security and sk_free_security are already in
> > untrusted_lsm_hooks in kernel/bpf/bpf_lsm.c, so we can reject
> > bpf_sk_storage_get/delete for untrusted LSM hooks in
> > bpf_lsm_func_proto().  I can send a separate patch to bpf if needed.
> >
> > Thanks,
> > Weiming Shi

Got it, thanks for clarifying. I'll drop this net patch and send a bpf
series rejecting bpf_sk_storage_get/delete on untrusted LSM hooks
(including sk_clone_security) and on sk_clone() tracing hooks.

Thanks,
Weiming

pw-bot: cr
