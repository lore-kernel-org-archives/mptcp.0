Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322802;
	b=nAhldJNJhV6GTB3haTMpDAImqgVnMt5MseS7izD9utALZWWhAP3DpTBqm8EY6dIa9iqD
	 TCfjN2crVH6wlhMby9Fqy/HuaSh7/+fWWJJ/doOHN0njweFfMErF9VYLVWdaIAu7Kz7nY
	 gfVNnnjthGDKv8B3fdDggpTJ9F2RKH2setT/gRCrsjuwchpRi98XbIZhFKjLbZfmpQf4z
	 esXZSDWXyL2I3LV6Kv6Sos1Cn+ALaO1GcNygSg6UamoW/hC1ri2R3fF29P4eP1qTmhhio
	 Orr5EUm56yiEMWul4m7zAX614INuHIQre9ifzxa47frytJPAV1mrZ5lAs8XSgc3W6QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=Pv+xLCUdKmP4wp7H1ejcL27uj7boEBcvV2sHrqe0XgI=;
	b=nUBkfQueFSJQpk8InrfMWT0fL5iBGx6yWs3F3QRGnZ4mE1D26mfLV0NafzdAV2jvwsEJ
	 idJLZ2y/FMbWyzVH/9wgfb0YJ1uVI1nGmybVsJnltv5YFbmMMzOqFoJrF9M2ZJrWa2JKA
	 3TL4oFhvQT+qua5LO3F3NNSluNo4B1Mzud8AxPQbY1NGN8G+8lpwip0U7vmIZ8NK3mPrX
	 gCVg6fxRYIRlpg96bKrjoFxK/5SB4WMI3900rmpkk4mnsQt5exTGA5sUf205LE2NX1hHA
	 PNqzPIpEby2TWdwYdlCIv4SmT0xaqTldvMADKoi8sez8EInxqn4Qvzz2iHKzMP8BxNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgLJoPOT;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73560606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 18:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73560606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgLJoPOT
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8629ef48703so97671a34.3
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 10:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322801; x=1796927601; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Pv+xLCUdKmP4wp7H1ejcL27uj7boEBcvV2sHrqe0XgI=;
        b=xgLJoPOTHQIaSwE1NL5PBdY7gNok2Av27kMZ09MJ57osiibavCtqw/BdguKdOH20lF
         Jl4Fa3saz0IR4+IwRBW4sP1X2d5x8HLAj7f/KOj0MALZHkVs13LYRYVUVUkRZe8nuYmK
         QXnhWeUiiE4eoeWCIMrIxM5Ya3kSiG+AdKbwEhWIJEwG8EB/d907NMETRQwJkUe1Ch+R
         0c4X/uJb/ZRM2PgTMrGkXJwMiUt9piTOl5FzsFqpE5IDpIL89WmD3gE52Wyc+s5yVeKW
         cB9u7SlAVlipyppnEYVSmVutgKP0gexhqh5W5rv/gpnNehve80GJSymOuWcKHxELdhu0
         QFpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322801; x=1796927601;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pv+xLCUdKmP4wp7H1ejcL27uj7boEBcvV2sHrqe0XgI=;
        b=flbzygS8Sh24CVgNHtXldtVd2jO99xrjJJ7Ho7tJxGpoJHZf5a14XMxQNGJvYw5V9b
         uMUmehOtE1iTj3mIEqDkOSxQKTjytmywRASRK4duqzQ7s6LdxE69cVUhJVgPUrgdNts3
         TScJTrRLtPUmiRG9ojjEyRxP/Daoe69E3pulKdexURFakapXQnUvGLhaV8Ovz7dQIWAu
         0VEl3lKH1BfwvV5B+S/S7/A/prbhMhSgJMTom0brV0gsf4dlzThP1brPLyMZgQX59lku
         5HM00mFkOC2rurOFidixNoXm3rm6QhGOhrdiOgRLs4QgHU58h27tNZ5zyTsPjuzw4pUm
         zo0g==
X-Gm-Message-State: APuU4Z+/sXOa2ezd7Llcx6P2YqAucPTeZBSjrhjLTEqi4w7qYdxJTsl+
	REpgTeXlZ3JApm41nl+LKYr0z5RTrN/MhF3MxQJo2YLwszaBnvziO/jOGeNma/s=
X-Gm-Gg: AZFdTZdcakc43ysYi2OvzJmEKz/yeUQb+WDEljdClaTghVzaLKQPY/yez0Gnvh7vGj6
	LebQJ7DRsHgIeyPCEZTTxos6hUGeeStdjdq7Av50S0LNOToPbWLXz6Ty5T3O5SBU88WKDQQrkBr
	A6JQyIulB+QuiBxXwxtsyCWD53jMkRWu3vtjbqN+fA8WdyhhCeqiZ/Ytm5I7Tm9U7xfW/DVHJSx
	q0juXwcc9G6DVp9r33JFigEHliJz4AKTjecn4AhTZxE5Oit+qTY49F31ydXvkTv8RXf9vykWTe8
	wXUMdzZD7bEIK2L/+y/JlaTWoilLpA6KaclMIqd1uJ2YMb5H5kV+D7RTQ1wde9BAm2OaRXmct9Q
	0I3EM3IoDpHl6qJGB+f1q1JP2IqdwtP189XiAht7uh2IxoZrEIWShpx5bgUHBXfJgWuSLeNVxHg
	MTtMqsJcRezoADB+JPKqZ5Q38nIIXOb6KxX8hXufOILwkARBS8WNbY6KYXga6x2YLBHeC4wplPj
	EkCh5YiYnfQlRZhlKtW8iFyg2nkLwMH1dBXnQC2N0iSbR4ONuMoyizOOKIMZKv9WFMliJ7/uGoL
	4ELs1FcaCoZxgG3Qklv2706zTfbPiitJN5pNVNjAN4M=
X-Received: by 2002:a05:6830:439f:b0:863:f069:4b91 with SMTP id 46e09a7af769-863f0694deamr2154286a34.11.1796322801341;
        Thu, 03 Dec 2026 10:33:21 -0800 (PST)
Received: from github.com ([130.131.206.60])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631670c44dsm31901738a34.0.2026.12.03.10.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:33:20 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
References: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
Subject: Re: [PATCH mptcp-net v7 0/6] mptcp: fixes for SIOCINQ
Message-ID: <863a05b1-f1ec-23f1-3035-e6c6da3a6adf@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 18:33:20 +0000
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

Hi Geliang,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-bbr regression:sched-mem-pressure(3) =
validation:sched-loss =E2=9A=A0=EF=B8=8F  (5 improvements, 69 new outliers =
to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/=
runs/47165126248

Initiator: Matthieu Baerts (NGI0)
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/8034805f33=
3d
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1230871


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
