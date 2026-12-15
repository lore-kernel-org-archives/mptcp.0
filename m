Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300134;
	b=lz7Ffo6hwdnFtgiWQqJDHZQWAHXkmUSY1h5kEmR2TBxU+9asYjY755thY54w3eC26VKD
	 LeZtlY1Cepxh0eIUqp1tIXr4hHKZcks3p0ebboCU6P4QjMXGN+wNCUU3xcL/GBNT3Eu/U
	 Dji7FMTLGtjMhNRvHmgaVZ6WQzF95hfHVwfTmXLyW5Eq71E1WU+boKQR3uKsaHWILU7CU
	 KXbDRMd3/LvXBWaDWg/n858zjLYcWAtQaWCUe+N5FhrfBo6q57NBiOEGutvoyKKILNWxa
	 JZPRAt4c4oINYLCDna4RnQ/48eKAdNeav1Zj3TVOcKVqpDU3W9hTD+AtZMDuxTRiF8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=WXQsVijDuggXxRj03B4bUHzP/nIdwF+wfrxUHuenEUU=;
	b=GKwVC4DEqD3KsiRbykT2QNDc4D/Jk7GKT/ZDHoU24RxpNVj9GkgNplm17WbtxVTTEMiA
	 5Fvnk34X7hllee94+ZjWLf5K8llFLwx/S7Hncl9ogrIci6V03o7cgv0nTDfdm/YXmWy+Z
	 dR80QC2mKR5OrCDzrEBbS82MwR69VEoUy5mE/zPa0CpQGKTg18svjMI9gr4t2qH1btpJS
	 q6fio8ZJlKtXF7tmWmomjKe3lIw69uKAmnheU9zE4mutA5fxUDFYxdWN/Gyioj6ljhtsV
	 eiDDvUoyIQmfOfvLqWkPNfrisCNWCG1iH96iRtaPT+w05P/Tm6GW+E1F3LErzz3lDdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="PG/Ke3nM";
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E4B606A321
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 02:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E4B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PG/Ke3nM
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so60137885a.2
        for <mptcp@lists.linux.dev>; Mon, 14 Dec 2026 18:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797300132; x=1797904932; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WXQsVijDuggXxRj03B4bUHzP/nIdwF+wfrxUHuenEUU=;
        b=PG/Ke3nM1+nY8t7oz4z4jPYAgu3TI9lt4kLohkqjZLlbMf1bAiizMdNUZF2tSNBanb
         LHCzXB/QbQhUHycNl+bOke+wLs75NVaDtxCusQqvw6/YAzaS2Sfw3YdxUTMagbUEwhby
         +3v+ZQXo3wW/BHQRRRWWYdgLM05yWpJdQKiiC0z2x8Lu2jZM9GasMoczxsunDfNVxL/Z
         hAK2r2m8cq9WXfuEfERngGUICBWCxuSbYEOKuMNcQ3/mmzhaFdAsAC+K3Ud6QnlaRA3C
         OG4Ztv6/gGPgQV9CI2Uwk+QM6DY/piTxuqDGqm5ZbvfUXy99WyzLgM8lcWQ0TaAvFfPo
         jXPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797300132; x=1797904932;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WXQsVijDuggXxRj03B4bUHzP/nIdwF+wfrxUHuenEUU=;
        b=g2DdetPXmJphfo7p6e5t7FWegkIX7KCncdhRkAtzp3KghyLDjLDZm7aWV6t96+dnh/
         WogXbonj1XeBYoCK/LqLC8r+R+oIcU9PTX4opD0/vqtG3083/EAVl/ZtU/NQn3w/ABSO
         auYsT2rBrRs95YDlK3Md4LCtOtL6i1qIgVZvC5fr7hOr0FpNE8K1gBWQNPf5p4WWWJK5
         Gv6Hsxb3O8GwAobwHEkrDbJUOxicOq4P2fkM3beJoxRI+PWRZfSo9Mz3OKcPcbQt/fx/
         7YsA9C6pQNdNYR+LchqEUpZ8z4355iy5GxGYYHZrVsB3A3dE8scIK9zOblUXkJTNk39E
         TT5g==
X-Forwarded-Encrypted: i=1; AL+hErFhQiXalYNnMgfo13rsfhEVnS0OkcoQkICjY5+yFaJ6QGeuRC+sZz9z6mq1oRk4SIIOi9v85Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z+iTnQsaOLBZUdj5K+/lhMCC6fe1niacA/ZqCyskkGEt/TQOyYX
	OmIKPVkQGIvsk6CCA0aIs/RTd79J/ZzCDeFr3muG1oblab0AJ4Vozo0gFL77fJMQ85g79dVHwel
	BWXA+0d2Yrw==
X-Received: from qkgf23.prod.google.com ([2002:ae9:ea17:0:b0:94a:521e:4a3a])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a292:20b0:94b:880:1cb3
 with SMTP id af79cd13be357-94b08802423mr1115162385a.46.1797300131703; Mon, 14
 Dec 2026 18:02:11 -0800 (PST)
Date: Mon, 14 Dec 2026 21:02:10 -0500
In-Reply-To: <179683635216.3148.3502435503695202801@kernel.org>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261207171102.3101477-1-bestswngs@gmail.com> <179683635216.3148.3502435503695202801@kernel.org>
Message-ID: <willemb.2173878dbfddf@google.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, bestswngs@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, kuniyu@google.com, willemb@google.com, 
	ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org, 
	geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org, 
	bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The patch moves only the lsm/sk_clone_security call site.
>=20
> --
>=20
> net: move security_sk_clone() out of sock_copy()
>=20
> This patch takes the security_sk_clone() call out of sock_copy(). The
> call now happens once the new socket is initialized, in
> inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock(). The
> goal is to stop a BPF LSM program from creating sk storage on a
> half-initialized clone, because sk_clone() later orphans that storage.
>=20
> > diff --git a/net/core/sock.c b/net/core/sock.c
> > index 5ed63d2d8976f..71096e2700317 100644
> > --- a/net/core/sock.c
> > +++ b/net/core/sock.c
> > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const str=
uct sock *osk)
> > =20
> >  #ifdef CONFIG_SECURITY_NETWORK
> >  	nsk->sk_security =3D sptr;
> > -	security_sk_clone(osk, nsk);
> >  #endif
> >  }
>=20
> [Severity: High]
> This moves the sk_clone_security hook. Can the same use-after-free still
> be reached through lsm/sk_alloc_security on the clone path?

Please respond to or address the sashiko finding.
