Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585255;
	b=XXTU/Ual0XiEHmiipyZ3bcsI4KdfiJAiTdoQ5uX9fe7E6x+h2O24+wlQaGzj3LWt8JAp
	 BzAa2YG6T0Lr65JCrbFl0R4YjboGuY6xPhg6/bIbTzU/6vSs9c2mSoEw04XR5VLE05ml6
	 2pOR/mB+r8Ie+mzEnz0ZQ6AUIZMAr0fH0sggGMGfvkncieHVyvRSHepgvJGFENPQiR9TL
	 UmuHKtSNqbLG29cFLvwzKgwD4sabMrckJBVFDcuxHJNPMMWxkCA6GIF9l5swFwSSQPTBw
	 98IsOpJ1PMwoiC2uR2bfGFFXrggPYac9wuIHRNomPAMtnXaUbpc1fLlt3TnpUzkb75w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=ZjvdFPgVKGUucNa/8UWOSwJoMDy6Lzy0knUWqxHSooA=;
	b=WJj46rRhA/y/b2fB3uHaCj+Fnn2Y5A64Q59Kqg6LFLk5QsRiQ90bBwgzXuTtYOdS+kRM
	 I9BTO6kzkwRtaFSf9LafbAMDng4pyAaklM4IM8z/j1iV6A571628cbwW0WME8z4DOA2fv
	 fqr0F0fyxT1zqZ4g+sbGqlRcOUyvmfZ8qj+X07MUSLSkTKSsSgYaVYMMDfNoJksdX1DB+
	 /2xgK9kSOUPiVOUJhkj2qZR6AsMxExZM5MtnMtgnJw7Cz+UILdBnqg8433Si9pY1K1b2e
	 NIoZUbFnZlzh/7COG0EwppHy0TlOuv1CKfAVRrJLCjws1+qiBaLZTMwqycRWb/B8TDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6+DZL+w;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFD9606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 23:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBFD9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6+DZL+w
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so3546081a91.0
        for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 15:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798585254; x=1799190054; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZjvdFPgVKGUucNa/8UWOSwJoMDy6Lzy0knUWqxHSooA=;
        b=n6+DZL+weI33HsT7jc2v1ks2vJZW7hlr9SqA8VdsFTL0UXHNWhQz0hSS7gLG7oMabS
         b44D3NWLQkgFasMYnhjzUewfe9Ssjq2JeFPwtKlmKLGvgR28eMzVYncGUo9aGm3Kz2S4
         kxGCdWaiL9tfOMy2kJ11ay8Rbx8F2FKJ1Ql9TFtNepfhpoevMMVLVvR4DK9N4bocqhsZ
         GjhDA8dNJodIj24jC1y1Ox1S/xHI5MISxZgsRTbwNuKnwNuFFNej54gnLDf1pIWW98Th
         MGuEE3+pqsKOuCnAbfVCY6u1dY4W136T3CckV3kr145mBon1e24aqpTNhA/mg0Pjve6V
         nkqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798585254; x=1799190054;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZjvdFPgVKGUucNa/8UWOSwJoMDy6Lzy0knUWqxHSooA=;
        b=wB0Rn+8axYCNUwsOk1LJSWXRRsF8wFxuKM6GM9V7qosto3h+teSWQDMoGzUHtds001
         PAEo/3mZNSZCmvxtiEIszSc981wNfXdAku4r/hVByXYd1gJ+UD4a5wiy8pgIIlPPLL6p
         wwhZPNdeVV3l+MQSFICbiRz5zIrsuLgdKBYh7h9/X6Cjyn7BgFHDcnW76mQpULLqwRjl
         pSO2H++6OwFIVX8VXJ6DZMjfJYY31n6xy4zYQn8j+lDoYUg/qx+SQxuV8DA/CASRbKIz
         BsdBTWqixGv33hggp/PkwmHmtTwtE1JvP2xycR8kUInS43HxETzsgd3L5RbaAKllDt1f
         aEtg==
X-Gm-Message-State: AB4q+uHnHVkxxtKwKRNRaEkD5iJAVsa4a47hASjolIM6SxP7snuiZFsD
	B1qptvJAWD+UBAEtKFpGpVgFm4NekB9BIvJ89DpsQJtsR1/O1DmApP9KkCPZ
X-Gm-Gg: AZFdTZcDdNvcCAYxqmuJQ85aYe9Bk91L6u1md3TIMgDsP90oVJ0UmMA3jM8MxMJE1re
	WTMdJ3cW8G5N6jP+PAA0rHxYxp1p2sa/my2m0otoQYO4NVvKbXEuQ7X5/0I3OmgW1lZixkp1o8X
	5RiEppG5lXiSIbRJiS/teahfhyUlkdgzsffhKUTBlZG4cGOFcDo5Cs8htat9OjzECFEV4kD3D7o
	frb1CQukXYcS3MVhsnR6p5OlEzufcfrADeJhRrfX2xTJikyCEcuvP+iXFC3OZmPVvOV9qvsblSZ
	dfaloBHs76dyz5ZpfemhRx6SyEUNDr+GYkRCJkyJ6Q/kySf6g0GpIW4D0E0sK/HCTl6ZMox4TP6
	jhYpAziFjkG+vHk0QJS2VpEB157kJVWLQlyfPFR+A/Rz5X47h7GdM6Lsq9syemH6uDBgttQJRaL
	5FbpevMb8uO3Wk/OnubzcCTMQhfw4EphccaGOVc8nlmQ13VQwDPPspBiquRmQY/2FeWw3NivndX
	5dew80i9NqZy6LzyuLxMCahgEyMtB6YP2GoCiJAUpLAOfoCWlFyrw4pGBY0KmBYZooAEEmbxamD
	w7V+MUn4p2l8fX3Xxz54BFJDtkN9chL2oK56Jkdx186LHX4mqXTChPdjxq8Fu4BCr6lRkkDlMdp
	bHQCjMftBv6eE9PU/3dW6axnqA/ub4sMYB9gDivPJpJjmti0n5Z82rbiptbtAtA==
X-Received: by 2002:a17:90b:4a12:b0:3b9:7cd0:2eac with SMTP id 98e67ed59e1d1-3bbbb0e89bbmr17562063a91.9.1798585253903;
        Tue, 29 Dec 2026 15:00:53 -0800 (PST)
Received: from github.com (ec2-3-42-157-136.us-west-2.compute.amazonaws.com. [3.42.157.136])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm33779183a91.6.2026.12.29.15.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:00:53 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261229213901.15625-1-dennylin0707@gmail.com>
References: <20261229213901.15625-1-dennylin0707@gmail.com>
Subject: Re: [PATCH mptcp-net v2] mptcp: apply cgroup sock_create settings
 to the first subflow
Message-ID: <796a59e9-6d79-a9ee-1695-afb8e83533a1@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 29 Dec 2026 23:00:52 +0000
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
- Perf: Unstable: regression:sched-loss regression:sched-rmem =
regression:sched-rr validation:sched-loss =E2=9A=A0=EF=B8=8F  (106 new =
outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next=
/actions/runs/52622296246

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/3fcfdfe1cd=
8a
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1256503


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
