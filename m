Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797309347;
	b=lutVKNH69XuVR4ZShJWtvUw7ty5oFYCc5syHvLbRxHARI3xhU6Kfl6KJ0ClNdNxCi5AR
	 xrmprfQ9lZbKKuevPS3g71mjyjsK81p+QHe1gG2Murz5QoJZKg/R35tU9McmUXyWGYZgE
	 gkv9vn1iBKDQ8FI0PMlhnK7USNm8Pg4eKcK5NEnxkrOzXhFyo0jU8RJlPK2NUbwBLr4f9
	 4/6xn1WmB1nf5fT/T7K8CHKvSqWSdiPjuEwb+NGQBzzCJZw+8n2BVO162CrYZSxxDTUcE
	 Hb98ptqoL9PuGozOlHLG4t59A8ClGxyT8Ziv1blWl9hMUtuVOselablHL4mUV8khNwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q7KuODFwSP/4ADDFPCT3V5vdAELQV50amJN/iAtSxTo=;
	b=PFZD0Ui7T8CBSKhkTki6jejX0RiNUa6ypClwRCk6I2e8J3a3YscGYKcefRHsn/dq5BpE
	 /0y890kPx8g6ISgQ1rViwITp4uBeTKcn1iTx7MkRyLQ4qxzr0PJ/O1CN9QrsQF6CyCaM8
	 i/2a45haRFhq1CUo7yL5trSUL2Qnw/RK9BnuzUwMZR+UBLuJ+b8FOHE6Tv0WgmkYCEnX4
	 82KEbLb3xeywoTN+jsoQBghUMx86bbcsODjyIy9Qu8VU+aSLDhrPo1nlP1CmJQ+SjUGiz
	 wZQU6Wjjp7F6XIRz2gXXlO6wBy00AIvgm8rGDrbdTAhFbpyXVuNuTLd1c5nf2JSiJmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAcqXpRj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7A8606A322
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 04:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E7A8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAcqXpRj
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b10d24345dso2871127b3.3
        for <mptcp@lists.linux.dev>; Mon, 14 Dec 2026 20:35:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797309346; cv=none;
        d=google.com; s=arc-20260327;
        b=ED+J3nryqtoib53fUrfufb3K/n70+I4m4xMtz6KaRz7qt8N2Eh/LDyLmWCQrBnroQa
         mLgjZkHGE6smNCTPsZmckUsEOYciaDsKsBlSc+Lg7FIHEQubCmnCxcxZwQM6jEpVaJyk
         Ilw6BykOguUNYpr7Zbh8yzHEzmVztAgldsCN5dVav3BhOJNFsHGLXc9oFqU0da4sjQig
         tCux7qAbnO5W/Xnej9M+7dUZ9ELV0ji6C8oMemgDpymQRKp3HjMATld9wwGttx1qllZU
         kij6XKHcKToRXnvyhuu2kvnsVTXtOvXUumsnJWH3ciMChZd9A5xUlBm7bNBrLIb0Ayhb
         +P+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q7KuODFwSP/4ADDFPCT3V5vdAELQV50amJN/iAtSxTo=;
        fh=HyXMsAxKsqtOWbq/KCUsbZfjHDEY0Etcaaw43FJrjqQ=;
        b=JcMSegdVhRF9XRAaS3YWJXjDQfnfO0HufHwP2yOI7GP6kZwqv45i+agYDSFOPUucDn
         kEsWlqUta3sFB7JzmnQVlh5xIAAOTfaHHQIt5g18x3Urlp/sJgYjrOgGMumfDaZun0Ut
         HmW3LzSORoavOF4hGDatiD3/7t05g6OaXKV1D4jMXRyv6Yyh26e+q32SI8lCVNHXJr2k
         qF77MDMVMQKORpYWrU8ewzk75hQ6O7yOlR45z6ib+ds945bXGVPDQGBdAWf7m+VdYsjf
         YrDOFJInD46qTApdtqz2S8lfx482IyChtChu5VZMjZ803Xd7NVKEBM1M6hpCH14W4NDD
         sb1Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797309346; x=1797914146; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q7KuODFwSP/4ADDFPCT3V5vdAELQV50amJN/iAtSxTo=;
        b=jAcqXpRju2l5QcS6sUZmKkLod6EuKIv4FfPIdx5eZ6nSDv6KIgA+l2moDtob5eTwaL
         msmnUGMB7OHk5nYuZoz/2KTmb4KygqxkHZE7LxjET5FoHfluXYpgsNd9SE8fy3DgdayX
         nj4pUC3X/pfMgOkTILDdFTomUF/rA34a9l0KJNUN2ss+rMldH+XuXENGC+YC2gnaP5pU
         4UOuXNS31xYpKacB4QDR8sXjgymZ1vmR6w/jtcKp1KGkJDcmwkdX80k4mC1qOUHRZ4XB
         tibyLPPdCJPrtzcOlNIDGrsDciQYdqQK+Sjo44j5tz7CxZ6cyc8dGd/Bi3N5MtC/blFt
         gFOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309346; x=1797914146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q7KuODFwSP/4ADDFPCT3V5vdAELQV50amJN/iAtSxTo=;
        b=awOnguLm0PqbmHrrag66ziBDmmzV2x/BUonE6aspWe5M+hjh7EygmAhAS98GYojmsR
         9ncD8721q6ThFlWXwE2j2/izDr4CxxE5+Lp5Q7OemyVJZbJQ6YG5kBHri/0w8RRtGV2A
         k4e3DMVUzWNpli3h+nGqLtl25ODRf5OxLTZbSZiGUM+96wwcpYQGdNgUHSn50mBSkXFA
         51ioZdkD3G+phTU2tAs/8okKAnX3IMojd7D+kr2mgREJTSAxFvbTd3ZAUPNIZ6FYlOlX
         F0uHmPi0aAQYaxso6E3d1f6YSW7wQe5CAdXNKguILQSNYJzy70m0nJosMqwJI8JUaNcz
         Km2Q==
X-Forwarded-Encrypted: i=1; AL+hErF1H+HUvHv0Biz0wxpLhKL/RvPke+kTzuGAIZ2fTcwrsPd9MWxoO25STMbVhNOAtWcLHgSmaw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFW5g/wcE0cd/Abz9vK40MMPDlUtIXb8mJF6L2YDqpT5OJ8jJi6
	nEj/AXpdHEzAnOoPSzkv9IppH/Q+YmV6KhITZYibWhuUy+q8q7c9MJWE/527BeERY0Kd7CbEWQ4
	TUN33hJSSG6xFif9g098eil7S75mxcoA=
X-Gm-Gg: AZFdTZcmMYr0FGiGS/eIP2GV1uOx74WvkrnI/itSsv+hjRW4HmSMYuVJP761JCm4UK7
	49NVkrk+brhr48yraikQM/Wm3m3bp29MXDKNnx60oPLh/GEvDu9lCJXBgdurtvJevxBVYag67rt
	TDEicOasyqw0waPzi0J+3bayTX7Bu2Ug4Qs7fvkuE4ZgBC3U492FcvQ5+iKRguDwXrrI4oMvX4i
	KklAxbzKeb77FPDpiTLJy9415be+r4sKy+GFS4y3sav5s+ehSIh7vNHfuT72fcqRiB2nrzVlErz
	x76pfS0psRMEJ1/ONm+eFdb8Dp7meYaEkKtkvVavzqzlXYRiNgBy3v2XJbDSE1SPJyM/Ygg8a93
	mMAXHPmbhNcRhBP9MkqW4e5GlNA09+xU1KPknPKlTbQKHt5/RSHEIeAhjg9X/4Dr16lxUZ2qYTw
	6U73DSnLpO6wjm6A==
X-Received: by 2002:a05:690c:38b:b0:8a8:6a39:37e0 with SMTP id
 00721157ae682-8b777580053mr44494647b3.42.1797309345740; Mon, 14 Dec 2026
 20:35:45 -0800 (PST)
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
 <willemb.2173878dbfddf@google.com>
In-Reply-To: <willemb.2173878dbfddf@google.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 15 Dec 2026 12:35:09 +0800
X-Gm-Features: Aa3M54pldJlrnQwomFzWcRhXoX0uAJP7bbsFkY2ReatRnAEJLuuLu_sKjCdb4Yg
Message-ID: <CANgPUi19__NT_bkjWhDvHEcoxyNSf3529uoMjAGEdp9iW7bOCQ@mail.gmail.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, kuniyu@google.com, 
	ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org, 
	geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org, 
	bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:02=E2=80=AFAM Willem de Bruijn <willemb@google.c=
om> wrote:
>
> netdev-bot+sashiko@ wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [High] The patch moves only the lsm/sk_clone_security call site.
> >
> > --
> >
> > net: move security_sk_clone() out of sock_copy()
> >
> > This patch takes the security_sk_clone() call out of sock_copy(). The
> > call now happens once the new socket is initialized, in
> > inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock(). The
> > goal is to stop a BPF LSM program from creating sk storage on a
> > half-initialized clone, because sk_clone() later orphans that storage.
> >
> > > diff --git a/net/core/sock.c b/net/core/sock.c
> > > index 5ed63d2d8976f..71096e2700317 100644
> > > --- a/net/core/sock.c
> > > +++ b/net/core/sock.c
> > > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const s=
truct sock *osk)
> > >
> > >  #ifdef CONFIG_SECURITY_NETWORK
> > >     nsk->sk_security =3D sptr;
> > > -   security_sk_clone(osk, nsk);
> > >  #endif
> > >  }
> >
> > [Severity: High]
> > This moves the sk_clone_security hook. Can the same use-after-free stil=
l
> > be reached through lsm/sk_alloc_security on the clone path?
>
> Please respond to or address the sashiko finding.

Sorry for the late reply.

In v2, Kuniyuki suggested dropping the sk_prot_alloc() changes and
blocking bpf_sk_storage_get() from those hooks in the verifier instead:
https://lore.kernel.org/netdev/CAAVpQUDdvhwZDaji2e8HgeBzC9Gwp0Gjs0g0nPjhpUk=
FV0=3D1QQ@mail.gmail.com/

sk_alloc_security and sk_free_security are already in
untrusted_lsm_hooks in kernel/bpf/bpf_lsm.c, so we can reject
bpf_sk_storage_get/delete for untrusted LSM hooks in
bpf_lsm_func_proto().  I can send a separate patch to bpf if needed.

Thanks,
Weiming Shi
