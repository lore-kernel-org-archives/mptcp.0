Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882642;
	b=EipzxehmQLxZLjuPWx7ArpRANgQ/lbohdtwXyNzEc/Mz27oPLvzWOnnJ+dL/Y1xoRcA/
	 Xi0sWrblPDCYGRGIa/UhZ6aLN1s23qUUvrML1bvG9ZN43BSCk8Lxhy6S16TrMeXUBa/bS
	 17Xw8pWmGjLS8eA/IKb+mZHjN+F+yOqkOvhjflrOezAKMSCs/GDpXTRAjcXYZEiop2Rla
	 NhJIuANqytGDBxLwVnkf+CoxXx7vUK0RunUemTCTtA/O44hCt78APjdL+TOC3zxZPxMyi
	 EtgweUfG+juqGFxybnH47RIEYJOwIouF8XYFYkLJJ1URg5sdaewqWkdtq+YVCigvbIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=P4UnBTRJBBhKcOUinEbbVTfqeiKQONfHuPpBXyKL7Hc=;
	b=Ar+DlOueCTAnmcFVY4G1FJY5/r68AB1GAgc+XtKAIDqY/G2Vu3hboY+IVRgF5rP8kowf
	 +QxdyRxMjqxPk90CAGOqfGAcasBu8kpw2cZprxDQ2Tyykh9q5Kn6XIlIyiU4+MFHYEtNM
	 J4i7i5JnitTfbobUTQyeXR3PuVt+7MeG6IURm4oQFJZ0NT6shkLhFeShv3MuqKvwIejvJ
	 40MddNK68GEKC0c2wF/hjOM9Fa5uycBJfKxcA1OaB4oYngL4GGPo1faCpmyqnrxSGkkEy
	 nEC7MCiLbA5De/kyznOKzS9tbzMHQV8A7cVIWxTgs+sQ2ySJudAFxeWeT5SN3i5v+3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x52FZA+W;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A2C606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 19:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x52FZA+W
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c649bfee7so399685a.0
        for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882641; x=1798487441; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P4UnBTRJBBhKcOUinEbbVTfqeiKQONfHuPpBXyKL7Hc=;
        b=x52FZA+Wsv0XZgDrJIuYLW8lOaxZO8QNEacT0ASaMvmR6kEj+2SQfYbcpGf+uDLnub
         XIpovboyqzfF1JZFSVTS89+585JvdM2FKP80OUgA869WNtYy1Qb/ewuqKXjyXZMGSsTz
         kPiD/G+UydzuyDplTMqvmEjrcCmtx3aPltD49q/qkT1oiEIUPLN7Jl8EF2zsbt5U6uWQ
         /KeuDGx9VM4/TMr3sWF0NdNDPe3LqPQ0U7z6d2n/pAqykCj27Zg/rxUoC+1hmOt7Eo+u
         3wwHrR2NbwN86MbGH7u9gwoWIzb5Nj8JQw69xhVBfT+0NR9dwrjb9y6ANWqROX3zen33
         HYRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882641; x=1798487441;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P4UnBTRJBBhKcOUinEbbVTfqeiKQONfHuPpBXyKL7Hc=;
        b=s0hMp8K+KF0gO7VXXvNtOfdTGa7d9OXa98TWuyETfSTEtgCjADlYqZgZQ14GxtWgQ/
         X2g1g11wWhmsa9APPaB904OM0+sUo27OItxrTB9y9q62XyJFUmioipAwCDy2Q8GEjVRa
         WoY2GeSXHOBP4wu9gNdIr0VpfWALtDEu7V1mh1yM5jejdNhhTjcorjd8ZPNBxdYhT4nk
         yDTr+TQZA9mAcXe7wsn38Ip0SMaJK/4kTSd50dtM6AVBHC74NXC17jZoxaKZ2rPXueoH
         aBLoxXEs8XAPQ+YfhKm2DLs9sW5gc6YHklbMKdfJhtfzPtlS2TX0pQm0foNw8m3EgKIw
         Ue/w==
X-Gm-Message-State: AB4q+uH7B5GqXUbte4xmDWfXWuriUEKbltw6v3eweASJkUozOMSci/Pq
	vpCXjzob1mCxw7KXl4q91RjCFR190g2gLFzRaLcn742gIE0/eFaWBZzhwZ/XD+4=
X-Gm-Gg: AZFdTZeeW+EkU6Z3GAsUvVI/hU4IOIYrccO+6/3SdIWo62h027SIYG06MmMEFV24cxv
	7Kz0yjGRoq/CgsK86ChCdipNse1gc2rJe0RTUCDcxM+PsbrnvSSMZs1oaNL0QzaSZ5TQ9+31Nyc
	FSFtnN4sRhtVP+jbzo78GzG0T38CjhyY0CiVOIgRre7w9OECp9RsETQYbCzQUfn45DqAEt5TMu2
	FV+E2Dr5wFBCZAQjEqgJgtC3+2ULVlSyGXXoiTajrlB4ZN0DDN402M0xlmxPtmFLhrEYCBgFKO1
	7FKGy8c+cwwlT6J9H6I/snKkRWDxHIUu6o6uaoqiZtPx/+jCEBgZROHUxwkCWa+Amg2qyREYHMA
	oNhGfvTPjozeDDLEa1fxaJ2tFypXJ16dB3ZYgnF8yoxVMkQvB1rbEOSjciHknIyEc1o6Rj1wqBF
	sabOBtTNRLntNGo7B+zIv8brD+4zDR/RVBJ7Ric3m8bbi+9kgQo5iW/VJZ1PH54GeM+7HCOrrou
	p4qSLJnTcqIMnJql4i6MrqTyK63fDvsSy3X7gxZsiWHmoQRfIWAwqS1FHtX3IamP/4Z34PpmfA7
	ZRunLmzlKMd9mbrbg7+ejclGebsDMi3juPMfRomN2YaQaCYtY/TrqkolGW+4lq7e4rq1t2QXpe9
	Qw2qwyBeqxSxa970+sU0hmVbFyS3M+O28UIR5
X-Received: by 2002:a05:620a:4708:b0:955:5da4:5ed1 with SMTP id af79cd13be357-9555da46148mr392481485a.14.1797882640778;
        Mon, 21 Dec 2026 11:50:40 -0800 (PST)
Received: from github.com (ec2-18-214-123-177.compute-1.amazonaws.com. [18.214.123.177])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95262f128dasm560769685a.31.2026.12.21.11.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:50:40 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Albert Ebbensgard <alb@metnir.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <20261221-mptcp-pm-add-addr-timer-done-v2-1-bfd747eefb53@metnir.com>
References:
 <20261221-mptcp-pm-add-addr-timer-done-v2-1-bfd747eefb53@metnir.com>
Subject: Re: [PATCH mptcp-net v2] mptcp: pm: ADD_ADDR rtx: always stop the
 timer before freeing
Message-ID: <c0a536fd-5c5d-6855-82b4-f81630784d80@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 19:50:39 +0000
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

Hi Albert,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline(3) regression:sched-bbr(3) =
regression:sched-loss regression:sched-serverlim(5) =
regression:sched-weak-secondary(3) validation:sched-loss =
validation:sched-weak-secondary =E2=9A=A0=EF=B8=8F  (3 improvements, 113 =
new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-=
next/actions/runs/50873941192

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/e87d991ff7=
a3
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1250566


If there are some issues, you can reproduce them using =
the same environment as
the one used by the CI thanks to a docker image, e.=
g.:

    $ cd [kernel source code]
    $ docker run -v "${PWD}:${PWD}:rw" =
-w "${PWD}" --privileged --rm -it \
        --pull always =
mptcp/mptcp-upstream-virtme-docker:latest \
        auto-normal

For more details:

    https://github.com/multipath-tcp/mptcp-upstream-virt=
me-docker


Please note that despite all the efforts that have been already=
 done to have a
stable tests suite when executed on a public CI like here, =
it is possible some
reported issues are not due to your modifications. =
Still, do not hesitate to
help us improve that ;-)

Cheers,
MPTCP GH Action bot
Bot operated by Matthieu Baerts (NGI0 =
Core)
