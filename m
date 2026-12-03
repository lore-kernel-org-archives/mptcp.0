Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295973;
	b=t67TGuE7GpG63WX0XBv/69kY49yp7KQRqP2uKk8AFJJsIm8cSw4TiY9rgpUMJB7llkQa
	 HdxZQ6PNFYm6VhxdE8+rzUCHjChfmXeSGyc8S/apMtyhvvlcTC3q6bt5T/ulgyTEE8i9m
	 O3qjhsX1GlCddoC7CWO61ltNHozR8yt4BKf9ApvE0e047g+9O1kMiLE/btQOP2wusKTRe
	 DkqZRUVpvsG7qMP+70vWMJsZVdBlpDl1doDHS6OMp4yooVM7Fsb+mJKVN8Uq23D0YXEyB
	 Tu9Dlq3puYw0yiGmOb8ewFDNBHqJPGAfKR8+uGkm2+NQfK0lnUaGyODqph91vZVlwiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=OtYJ4VSaTnEJjvXR1ERNyOrl1C4brK1LvlUL5MfG2l8=;
	b=NLOe7Qtwr26zF6AGpA+GkVF7MNIzDMhr8a6q+wHqxUkUJhuCUqIq9TiZ+INa8k5PtjPW
	 G/OadiH41liCobortzhcviQrmqCJzeurtFFuGmaHH1CamnOTXrToXthWqAY/3B/FPZRP8
	 ipA1l8Gsw6OfBGLTNZyrrNNBwN+mKww6frSi+VZd8EodkLFVj5p+dJo1F5ae9XFRuhi2G
	 XatVQZlBBg6r4hHYuJ3PrzBQI82DebYPuIQvNkzIToc2YDOR00Gs+ahcaPvhCQzahcu0u
	 HAY6WPYuEYiTSTp8bYlfcSI4g1JFfrXKcZQg9f3scpLPaRwrcPZa/MfP9eqNNBsCodw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQevpg4g;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297B0606A32D
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 11:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 297B0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQevpg4g
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so5321673a91.3
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 03:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295972; x=1796900772; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OtYJ4VSaTnEJjvXR1ERNyOrl1C4brK1LvlUL5MfG2l8=;
        b=yQevpg4gVPjNIA5teGS8Bzqf77oFcQyhpMSQqUKZxhqv6rfUZWPyZqkKdCs+vY171b
         iyK7uZHm8ulfi665cklMzpC+cE2eP0wXRgrnpJ5/gZL0TqKBvVxV00iK6dk0PePu4cS6
         7th0eT+AK6fjMPTGEF1seUh7thj8vKPY0e4ldhsd5GRqmr44/zV58ufGHcxEvwdeSTEV
         hR6K4RRJU+4cP2fIXCIVfmN+I/JMFHnY+6MuoZQ1sH4ETZQ2uDPNzeCpmSpXEgvkRjbG
         ark8httyGMjoDTHJLALQWzFRNZx4VUaib0WLJiX4+bs4dfM6p7LCUE3JBJYSQb2naBa+
         m8Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295972; x=1796900772;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OtYJ4VSaTnEJjvXR1ERNyOrl1C4brK1LvlUL5MfG2l8=;
        b=TudhjOrb4i/Z42EUHLQIIk7BcX7CT5rfHTxDZAW7WysBO3nzic2YOKR1iVCBnC0QiQ
         4EtxzZGQ219sA6XYiv8dPI0SG/zMMcxoJzuUpVhqnDu+3xv/l5GJ49zsLWMQ5ZBRwJXY
         cTf7QYfz8wvCfZaXYJkgUQIXrBvhl2Z3+es2DcsHkY/QB0rLq014wWdo5LCIBnVaqLIK
         Bgx/NRrPE8MyvyIdlpx3df18e8hUcTF3C6pUe1JOMSiI326eyrxvFLwZieHC3lk4jDpb
         9ZEfIVEKDnh4ovjnvhP8T1XiUWRKjjAaCGuBKDIIotWi2a53XhbekPPU3HjbH8lD9e44
         QrQA==
X-Gm-Message-State: APuU4Z9SZv85iddOEDikbko5gFzkx/8unmlBbDpCEppPRpv6a5XQgGax
	Vgkc7igbSlPBc3MWA25XuNXSmJPEUMKrl/7rEjhKNZfe1XfcKDVok7ZGIQxZ
X-Gm-Gg: AZFdTZcYf0v/w0+1BAYQasDAIdo7Lg80hp4s64bA18cofMnwIJoXPh3Np8GJvf5x8km
	iVohK7lJZQAoWbbhcp9l2axCoI30wb3jIyYtrZqUdX/ydys2c6wKciKdxmrmvinvhbEnQFXbKk2
	vG5rCS8F5uuzOUHpaXf4h6d3vSP0eAZWibT8MxVTeppL6nUcPcswjfw4Xp++cVMdR21cuHLkDfS
	1YgyQVgWxH5UqOu01UX4nCWSoPipRHZjbRZZWp+OsljeWvgAD8S9GZHYkbDPR31WmtAFhLJpypO
	IszY3DUAKpo88/GaWklP3b88rXpyMtoxhmO589FVYYmxXxyd+pUNeJMcojeady3iCiBo41HlTCn
	f5tIRFrJ0Y7SE/hbFaoibV+QkZNO1ejr7cw8BUVRuwoi3JBaWYZ4hbPBTL/w4BnXrSTCBBbr0j4
	/1vvJvc1MxnzOPol7Wcy7autlL1zVrMURPbBpEAXdRBjpMzSTvWXaP5GHEn/bMQaLcQO3hvPfJg
	d+pxjyqxf58HXCQrWAUVE/dkMJowXj6ynVY2DkkA/Y3t3Rg8cLghvkvFse7qG8T3SJ5Gzqfkj7e
	4Z1V0ua0+kiCnW0pBUz8BSbyXBeLB4oVfFXNJFQh
X-Received: by 2002:a17:90b:4b86:b0:3b5:35eb:5e94 with SMTP id 98e67ed59e1d1-3b535eb5ff2mr23671706a91.41.1796295972242;
        Thu, 03 Dec 2026 03:06:12 -0800 (PST)
Received: from github.com ([20.3.238.148])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdec1168866sm13946387a12.25.2026.12.03.03.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:06:11 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: zibuyu <zibuyu423@gmail.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261203094509.3382752-1-zibuyu423@gmail.com>
References: <20261203094509.3382752-1-zibuyu423@gmail.com>
Subject: Re: [PATCH mptcp-next] selftests: mptcp: cover mixed accepts on
 one listener
Message-ID: <011130e1-65d1-bc69-f573-ad779eea5713@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 11:06:11 +0000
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

Hi zibuyu,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Script error! =
=E2=9D=93
- KVM Validation: normal (only selftest_mptcp_join): Script error=
! =E2=9D=93
- KVM Validation: debug (except selftest_mptcp_join): Script =
error! =E2=9D=93
- KVM Validation: debug (only selftest_mptcp_join): Script=
 error! =E2=9D=93
- KVM Validation: btf-normal (only bpftest_all): Script =
error! =E2=9D=93
- KVM Validation: btf-debug (only bpftest_all): Script =
error! =E2=9D=93
- Perf: Unstable: regression:sched-baseline =
regression:sched-bbr(2) regression:sched-mem-pressure =
validation:sched-loss(2) =E2=9A=A0=EF=B8=8F  (69 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/470852=
21074

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/f7731a2c4e9f
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1230409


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
