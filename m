Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798250973;
	b=jwlDLLSaRlBdlCnB7Q9Gde8saqWbWxVefqytNJXVx/EsuI8I+bqGS29SMnkPN1OF2c7b
	 pT8gopDRneoY/ZSGai7+DhvpEe0OUd1/peYNgSEwtKpu028Ytj/foDg739yU+b37vXWGv
	 mPtYjBVeuD+ZNTWSwc/DAaEkR6jDu8tsZfWU1b5VcynYoH9BDNtsn+r0Jx38zfjrvrq33
	 Jsiq8Efq4Ck+75Q3prN35bXGBWlaBQ3yy0GjzKsTJx5ot7dyS58aqiSLDNlkkmR/ie7oA
	 P/j4dCdseoIVIgjOBYJeu0QhGkq3vVTaE2KV0P0zFv8tF0IXpnQWcEIVbMXOmFkw+HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798250973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=WvqZ+A6RCpdVPgYLupQJ26px1FkjrLyo0zuV4RZme90=;
	b=xVLDtMt0d03fWVEYC86ZetblQPkhR7oXE2IqyhRFcmAy+7Fo1yUqu1MVl3gBDbDN3k/G
	 Jp+RrG8KDIhUB0eL1SuwKPap/TA/lWUDUJFqWzB5tgK9FM/AW+/Yta25M4L7esGucg0d/
	 f1B56vyvQR+o2DMr68TzmBkzazuiGcxYeKB1Do4N27bEF87QU42tPB2+UYMSJfQrKzk38
	 Q693qcnvRH0cYQR4mDnqh07HAo71uqXhfFoSd2PC/zz4mXbZPKBmMbV1OFnC6XRP3WK1T
	 2eMChKLwzCMdOk/ml4DTanmLL5dbucki+9pitr9nHQxmSxZUnt9EmbAD0DQpwlD1D2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aqd6dzMo;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D21D606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 02:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D21D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aqd6dzMo
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so1710783b3a.2
        for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 18:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798250973; x=1798855773; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WvqZ+A6RCpdVPgYLupQJ26px1FkjrLyo0zuV4RZme90=;
        b=Aqd6dzMoE5y+dAgdcwJaD2jAz+J1PnvgX1lYywAGxJWoxxcy9B06IaOlI2ZctX5stB
         NR5Ik4MZ0QQa/lzbV23dMc/RVJ1DvohRRk8E/QHoewTl5gRcEDK2ojG1HK1KFIF5NxkT
         WD/vvLRGeZPVSuYro4e+cNIMvZVyxWXrAYCazWisSgW2chVewWxuCnfgcwxNBO7mj5qd
         CIB7+9EAB45cbkHWBGNtzgs6MttrZuVtTvM5co5GBLOLZl2PpgmOvhoDfJovetk/3zRu
         QB6U022nkm99VhBXu/Ae9LFIqBhOyPFYH/XUnJMPY3/B7TCEVA+X/Lkq5PJOSOSUR+aT
         bioA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798250973; x=1798855773;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WvqZ+A6RCpdVPgYLupQJ26px1FkjrLyo0zuV4RZme90=;
        b=Ut1s2+9SUb9WZ/akA8BFeMl+IO4SSRgT/9LKZ7tb8tIG0lf/wy3uYRuzzsn4OidVqR
         Myv3ZRH94d8PjkaLdUdu1R2BG0c2gm8K0wCpBz83tF1UH+QterCwftwj1IgS+UNV2ywX
         CKulhiB8kGC2l6uCQ6sDWPEAF/GdZ8KVU+n1cVwkuOGDJynBu8OZLTkwnaoaBaa746ws
         VrlKdnX+gCzNyj7jl+PeX1gfIIuct5msgQRdpCAPZwdp9RKoAZZEqAyMhrjEk8fz/MWJ
         pp2yru2xFH+6/Kgh4ye0n7+cbSXekqPQQ3DcnD+4LZA104E02XzewBhJCqZscjX+vMKb
         eO9w==
X-Gm-Message-State: AB4q+uH1SgsblCnVV7m0oQYYDvUd26pYKKmVwp0LzsW+flCvikM5Ag1i
	KQy7qUW6vfZzLfzN6txbFwt9HM0Z9313lEvER6XJy2i3mkDUQ/Z9SXM=
X-Gm-Gg: AZFdTZea5q+LZo3f+QhohH7cOYu9YGIA3p3AWBkvdNKpLo6xSmDjcxyHt8vzYhaa/cH
	npBo2MMK7UUR/bX+s2hbkuVp+nL6ej1PjEHgsX2eYZR2bgeGb7A+aGVVkbYTlRHIOpB45IJokFF
	zVi+FKYpJwH6rgBuCmFcHN9dhBMIltAl9sBqH84bm2mDAD2j8vGUQVYwvFNf6c9f6Y1jHViIP5S
	a9Lx84ipnnVhyFhwrzeqI0XeJOKuX6J+3/xjQ0Fx1/HltkjJCLEtlBL1EAJjb/YG8Y99L8oxiJg
	XHYvh4WHPD0pkHFsgCreu40JnWrCNDhy6tasAodqNXyJpt6vV08aLl/zhkHoDUCgzad+GkhKk3L
	UPojnzslmXMiqhuUg4gjvTIa2zIhgxZ2Xh2J1TKGTYBf4220GXklFVQwn/vCgnuuHa66V8mRlt7
	kHpWizVYruYHHph7db32dgHdA5yqMXdSXGOApM58u1qSI+68Omhc03TLxfwE3HRidkxnACoXOpp
	ejB6uVm126AfBdKg/T0WeypYR4nZIYYB5ILE26wrrNihhSX2OQD87gn20j1M/G/sxHJ3WEZdiLA
	R8RCQzRuMD0lS56Zvc3pv00pK8lWDlZ8bjwiyQ3BuugOX5BHE/7MmdZDPshAXGo=
X-Received: by 2002:a05:6a00:e12:b0:8e0:b503:ad9b with SMTP id d2e1a72fcca58-8f274b9d3a0mr10150345b3a.3.1798250972572;
        Fri, 25 Dec 2026 18:09:32 -0800 (PST)
Received: from github.com ([4.154.238.160])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm15527670b3a.7.2026.12.25.18.09.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:09:32 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261226011200.12888-1-dennylin0707@gmail.com>
References: <20261226011200.12888-1-dennylin0707@gmail.com>
Subject: Re: [PATCH mptcp-next] mptcp: apply cgroup sock_create settings to
 the first subflow
Message-ID: <e845551c-c78b-f15f-bb8e-cfa459648066@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 26 Dec 2026 02:09:31 +0000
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

Hi Hungyu,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-rmem regression:sched-serverlim =
validation:sched-loss =E2=9A=A0=EF=B8=8F  (4 improvements, 129 new outliers=
 to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions=
/runs/51877354467

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/f77dc1afe269
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1254009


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
