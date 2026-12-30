Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661298;
	b=rAI/k+OKG3tjnKzOiZCxJCZDFALjxDmLw6A5RSNcl6APcsZL7Uxz6PvgTxOI7cW4Vqh3
	 t5DRBAK7M/BzzUZXbhIbKEQGVGE0W/lgqIOTcTpNqFZwG/P107FRd7dkmszU2m6t2qkP+
	 ptxPuAxLVgfulZGDU0lbunEeUv3rGr+PdJttKwBCemCUGO2UD9RYlGj4EvXP4GgWQSaFu
	 p4e2emSaY1uQVta3XDui3s9eAn9l5zfCr+nHLyT4D40tPpn5XRJyk96qRPXyiHbvIu8FC
	 78v35moQtOyHJIlGEO6BUn6jQZaIVmlj4Vl5ffVUl1jF9WcmD4oQXd9QL1SWvMd5rPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=8UZE5eJHMstO7ArNTQVYVxCrJtO+/W0YOAHrZozMRqw=;
	b=He3UewJYyJGknIlayATtKtS9BlIjHwQdfNRG3UkAqkCkUB1WRyw1VFezr3nujCML1zUA
	 ZS3Z1cyVEf3L7PELGZTgEgqOOcA71iNKoXpjT1HfGwfPLPavVSXNt1nBeuRvVL2oxqKvT
	 UjF8gkcggaPDIEadfvLAzSS7fqIEptcxeuu0LH+eftDchsFnn1tf+r6Iwuo751hPjUlvM
	 Rz2wbYGSvF+gyvqWlEn+ZcRdzQtH8CzMDvEuT8JUDcQ0LeCv3jGSxesiRCi4cCr8lJuvj
	 vaTQGr1kD8zDlrBLG6+0GK77+nyIlYfCy8G/u1hLRQMr5sTIPaJwjByPG8UKZMth0Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Kt79jwj;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A24606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 20:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Kt79jwj
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71dfc4c7511so6328781eaf.0
        for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 12:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661297; x=1799266097; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8UZE5eJHMstO7ArNTQVYVxCrJtO+/W0YOAHrZozMRqw=;
        b=0Kt79jwjNw9LQJaVjPFMXXOosGiM7C4DJZGVuEQrLd0JVaJVC6dvC3RmtqUQKE+W6Y
         6q3F0Wky3LsbTWe/PfKTBpwfdyYFrayaVmwFOOmcMZgARvgCcgQSzcLGIv0wpUra4SXH
         D29wYX6jSbm+F9lyNOpERjMiguYwenic2wmHnPo6oJy/08wLNb+QEmyebzlHme+/p6Bx
         kLeI5BtLBUGFRfRGC49/Het349uysChIfj8f5jSM/QULL+rOzQkWUWYPChSEFgNrVpQ/
         L/pLZyjy+iGWxBjGg8gYDLL4qTHjwyJ1EnIC4O+M2m4MLmWnHT7/mYgI8sfEGmuZl/JE
         FSZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661297; x=1799266097;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8UZE5eJHMstO7ArNTQVYVxCrJtO+/W0YOAHrZozMRqw=;
        b=nBHL1awUk2SGLXLXw88sP8jmJhjq2fm5rD63Q9CQJKD6Px0/GdBjar8/ChKlrzL0GE
         ohHVP3NnkhfHlDZYzC6w0zxG1Dg3St3HMK6e9VVH7st2x16VzGftN7H+VNThrVayDNCQ
         jjFjLv5zCtxKh3XUSDd/HRiMBFX2Kkcm3h+YXZAbd+2UNrfXusJ8Wp/vQBN1KoWSG0Ih
         1vT+brX6ve9fWXc+9jwFjeP/6FWdYMBelBoLL7ukRBvOnEaOllZq3YJhuIm4ZlA4yRUe
         ZlqOeSnoxKbgqFUJxGQzPrmiG9Wr+9FF8cqoYBqNgomu6fDJF9vq0dBVGxnmvmjNLu3I
         USWQ==
X-Gm-Message-State: AB4q+uElE8PYakLUz80PdzrY3lgRAadESVO2faYQSa6DtBHraYpmAynT
	8exYbM/5eujBU+N4lFFSjmK30pzdb0WSGbH1Ci5OEDV9Mm1CvGtPXfk=
X-Gm-Gg: AZFdTZcqumYBKhevfkMS8QZeiwMX13lX9UX73TEFEgyAkDbeu1QPuIek1dlLvCdlqC1
	1glQwWPclAE0XB1H1JN+o2eGb7L4i2eDmY8lOytoemccBlG/HbyXMKPJktoFW5Iw8UpQpMlAeom
	QWJ55mOQ8xFnbSJU5vtN1J3boby36P6eI9KIemxqJ4rg2rJMBJlucdN8/lifX9SebpCppsKhsKg
	GAN7TyoMHfhs6OcsNBGkNxd1X7jMiHTNsBwqRm+jteP12wnLyLe3XC+3U1VC+qWDak/JeymK9JE
	qGp1bkRexPqHftAp82VBdGIyimScLHtOou1HSBvIMSwpbU+siaiLecMusn3P3Gd+JcPG2gAkb7Z
	86XKFKPu1eabrccjF/Y2ACoeITvXi1dHLsspAiciKyxseF+mEB0AGzkp1kzQISHQ9jRPm2QDzJ4
	BVVyJRpfDrc3Ou1lfy29vL5b0dmUx7MYpUMWaL+7biVH5V6koaG2wj1Rqm+qZpAPErQ4DAaaG5L
	r/nu8HXZ0esYnJEmfnVgoiutZc8medKfr6Zz28HPpAkSmticc1aXBA6dg47sylNazpaLkTrgEO/
	AVEBfATlQVeLe2D5yxSLNAdBlb3UN+j9TGJnjcaE84CVUvk7XupO4iTrbkkN398=
X-Received: by 2002:a05:6820:1c8b:b0:736:4a8b:8631 with SMTP id 006d021491bc7-7396e6785e2mr17184125eaf.60.1798661296782;
        Wed, 30 Dec 2026 12:08:16 -0800 (PST)
Received: from github.com ([20.106.23.230])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm24018709fac.11.2026.12.30.12.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:08:16 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
Subject: Re: [PATCH mptcp-net mptcp-next v9 00/13] mptcp: reset fully_estab
 after fallback & reject MPJ earlier
Message-ID: <ae6ca1bc-6c12-f0fa-931b-86006b5e5c19@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 30 Dec 2026 20:08:15 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Matthieu,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-bbr(13) regression:sched-clientlim =
regression:sched-cpu-preempt regression:sched-loss(2) =
regression:sched-mem-pressure(3) regression:sched-rmem(8) =
regression:sched-rr(8) regression:sched-serverlim(6) =
validation:sched-baseline validation:sched-loss =E2=9A=A0=EF=B8=8F  (14 =
improvements, 83 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/52818486358

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/8a9a20cdd108
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1257276


If there are some issues, you =
can reproduce them using the same environment as
the one used by the CI =
thanks to a docker image, e.g.:

    $ cd [kernel source code]
    $ docker run -v "${PWD}:${PWD}:rw" -w "${PWD}" --privileged --rm -it \
        --pull always mptcp/mptcp-upstream-virtme-docker:latest \
        auto-normal

For more details:

    https://github.=
com/multipath-tcp/mptcp-upstream-virtme-docker


Please note that despite =
all the efforts that have been already done to have a
stable tests suite when executed on a public CI like here, it is possible =
some
reported issues are not due to your modifications. Still, do not =
hesitate to
help us improve that ;-)

Cheers,
MPTCP GH Action bot
Bot operated by Matthieu Baerts (NGI0 Core)
