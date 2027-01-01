Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788036;
	b=VxjzcSqchanlLsh5gB+leKFeyzjMrPWK8YbknVsyku0uNbOCTQF2LUUgLXFSD5pYP2mh
	 77AR6htpPWdNFEWejnqFrq1+tw49fIKSCM4sd/eVqlZJgClf3v2YjCu7YSwCtVBD+iw4c
	 BM6d45VZqsU7E/sMG7z3TqpzstkgANtn+Z60Oj4AUpX9nKQlObGNK1IZvLjZl3SYmsK4j
	 gjGAiiM9dIS1riGomfEkfA7yuxcP6IsZ6pVI9cOplh6ty/0Q6vIDgX6ixEJGX1gWuxOsj
	 tC25sEmTlbG9yrudz3yOhFlPUdNU1cc+ILUKB2+UC99NSqQFWyp8i44sh9qGOKoEjew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=ZfbImVgWzxPaUMvSdzXwVt5r6TT1yvcrYX73rE7RaQc=;
	b=KCq2kp8DsNmjrbShW4dtvQ7YL+LbvTD0G6D7s3u21XIRneuf8psJfzHtA+aTmZwum7sX
	 1RI9l2Xd2a8NIMXMDjAn9fRkpUez80KSVN7Q3vpsNCgEYfV/7AGBnnbv2OwDx2kR/EHci
	 orUlht2Y9V8Bimq9QAV85EzS3qkGaT1BX05lFyFk/s+9YcgAdlUBXQzdqz4ktlfyPBgYP
	 /RLU24p43Apg7ECdk1q+UiZtmj4Jl2cstuOVTLn3i0ZmcBZMsWEqRLj19cynJk14awrkt
	 q9tpgLjj+Oth++ktvAehedoaek8RlIQAOiqSJvTEbIl44NOX6yp6bjRpJ8d3gSfgWLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUcCBMWc;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506B9606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 07:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 506B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUcCBMWc
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-7206decfbc3so4821381eaf.2
        for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 23:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798788035; x=1799392835; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZfbImVgWzxPaUMvSdzXwVt5r6TT1yvcrYX73rE7RaQc=;
        b=vUcCBMWcSHe6UAdCq3XAQ6GsuQg1y97Xo2PwpNd4QvkueD5c2MScoZZBvjGsQh/aBJ
         wl8RgOgnfd6T70+fl91/Af+0ncZPiDnTXnVUPH6GJFKrRs1lkRZomeehJUhbg4lkZw1f
         J3ZnDTcf23zTmUSaDzOlwj1p4//DGmsQS1Mb4TmAs1NTC+a2ixqTLHhzHuMV+NwUMSB7
         FGp/kipE0UIpBoMZjMPz4/U2mg5KGDLawq2sya0pax61nbuAxLXI0FcG15qWQFWLSugL
         LHifwehGBmaFJD7K9YOD+uFtdeNeOFaWI01ARG7KqWmstc3xT9laxbMggZ9uixDoh7eu
         AFfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798788035; x=1799392835;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZfbImVgWzxPaUMvSdzXwVt5r6TT1yvcrYX73rE7RaQc=;
        b=xPTbZZFaF8z8uRog11IjJCm45AO9s135xIPyrvqGDS4TisW/4WpKdQUs38nJ/zW493
         Z5PzxrUTJG4hQCAzpkPXNwl4ICL0cD7GKcm08zU/BfmxRMpqnu9Z47sUCq9OHEet0RRM
         EPJO4jNs48e6YJxn9at3jbqAP2TtR04qyRCvs06IHo/7yrPMBQNqKzl5LS9QH/ukojLZ
         tOCRP4q1KzQ3hD1pUWNoYdNGKh/AgjBsLytrHXooGq1+dfG71aGGPh7oK6VqAymveumz
         m3D8VLIAUhMphtemDFNWfhoAoAnZQllGy7qgpdxIwBlTB65qspmLLnLy/hjTJ9u98spd
         hatA==
X-Gm-Message-State: AB4q+uHDFy533yFlVXddm0YqGi7tDC92ThFzYyay9NrSzcznMlLSkvdB
	LR8OyqfQBYS8CUM3VucWHeNNeKBjrNvDWt0g9Qch/3wd6JXoZU0oJJY=
X-Gm-Gg: AZFdTZfgoRKbPyPwqeR2tfSSiDnRYKOwLu7Yd/mfTCJV1o/m3+Wbn+iDjkxV0dCDkRr
	D6qeWnwJSbAlue3t9Jbb3px4AgD7g/GKWT0rXP+JPw5Sl7DqDcx5nxvubcruTbw7uRzmJypvOuK
	I9UjfmS1zjq+js+xTOTjRSDGhIdGhj6Useren3W9AZnvyHrzoQCTeVI5G9BDS6Ji4aw09arqUAz
	HJ140Y1nup37wvJKV+L1iw+ZHe/QGXYB8zCFvjgEPbvHdREyD1Nucg7TBXdV7J72dd6W/XUIvZR
	SkFWa37oy/A11acmd1BUvGEJdCYPDTygHDVz9dOcs9zhRMchC4KuODwn1y+L3jLVMZsFuDE3fdR
	LtZb1S3IPFeEyQoRYVwjwSBpeuEBpMuNu/hxkh4N564+Ky1EJYJmpjWXo6ouoIjYPvadKRdcTVv
	FUs8KDd1cNeiBGHk706IntnW9DZ8fFRfGu0VnMKtHSOluthGVbz+uuaaQaCAXtUeThVYx0sLpqg
	Y7HWlQlCVmp2lVeblyHxswYAK6IjHbTjrvObxvizS7i/3Zpdh0aYRqfVV5pHvBeNLZeHBop8CW+
	C6cHefkLRfdoYF4n57uW7PHMLH+vZWq71q82WGT05UfhyJc08880FFnRaV3R3uM=
X-Received: by 2002:a05:6820:6ae5:b0:71c:6895:4aa7 with SMTP id 006d021491bc7-73abcd62b1bmr22255241eaf.9.1798788035147;
        Thu, 31 Dec 2026 23:20:35 -0800 (PST)
Received: from github.com ([40.74.205.243])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-868896c6d8esm4380790a34.20.2026.12.31.23.20.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:20:34 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20270101060105.465640-1-kalpan.jani@mpiricsoftware.com>
References: <20270101060105.465640-1-kalpan.jani@mpiricsoftware.com>
Subject: Re: [PATCH mptcp-next v11 0/2] mptcp: add BPF-owned subflow avoid
 flag
Message-ID: <41344960-aa10-d250-2fb1-56c9d746147c@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Fri, 01 Jan 2027 07:20:33 +0000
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

Hi Kalpan,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-bbr(3) regression:sched-mem-pressure(3) =
regression:sched-serverlim(4) validation:sched-loss(2) =E2=9A=A0=EF=B8=8F  =
(5 improvements, 116 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/53099986257

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/b01b2fd35ecd
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1258189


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
