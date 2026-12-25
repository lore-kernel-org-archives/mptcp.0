Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798180682;
	b=fTMyt26argiRLBALKQxttSKJPYAZ8cxF5pGiZaykXyPK/yx1JjBv9j+VCb2k73xV+HOp
	 Sno44+fYr8CZUgkg6SDvHYbcge2LMhIJarpgOP8YEL9wEjVZYA/CegoJfXvzp7aX8zGET
	 ekmA37eNri5/n6u/j7JFiiCi/f14k1chYosciFkSNYlt7QaUwNvC9NBGXSF4p/CTaoej5
	 oCXiYXt0/zWW1LsMD41RvJuVQSfv7xE9HzfAy8YNhpxL9qm5dkddA1G9RzEyG5yhl+Dub
	 9S087TwFOTjXX/gqsHbrNJfQiCEdK0vLuqoMl3THI60bnw176KDaCg2R9zgy/6BvrJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=WfgX4tpNxNbwrCadKS4iswkw+LhkdO33SuDHweJ4J80=;
	b=auw7nLtWhXlK6jydF5+H+DnI7+6UCu53hMzybPKIHuyvadY7KubWQQvLHRgIy/MRDUzB
	 hQp9TyPw1yrVy+bLW8C4YzQrk4U0VzQdFOl4ndmXK4KV+VBfae1f3J+LU7rWtacCwIG7+
	 rBOev0L2CHnQi+YZEk3FWLWsO1Ys3S9jq0+KBbtoSHKLklYNxCMTFPa/TD8uQ3r76t6LH
	 Ma2aOTzMJvUPxIwV9tEoCpFNUVMRJfNIYtmUqnpisPyw/ZGIcGvnGda2wyeCh748CZEV4
	 To9tacsoa+6Eyx5Hx2X0rDDmIiC/SIjIursTWAiXSdUXbRke3zoEzkM03DJYfweEZZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xe2lyjQH;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D450606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 06:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D450606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xe2lyjQH
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f71bcc2762so18911465ad.3
        for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 22:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798180681; x=1798785481; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WfgX4tpNxNbwrCadKS4iswkw+LhkdO33SuDHweJ4J80=;
        b=Xe2lyjQHydAIrqXjF1BBP1srsNYKmZ6zuXtSEOKiEHShHVU8ToGbOgmTGOXPcD6xOY
         ajZlUlhBxHeMWq/TcefFo8zuinKKfw8d8+iqDyE9Xiln4sHoVeJF/PAunrLI1gWeS1u/
         XIapELzVKDfF/A5bHRHDm9ESBV1LzmqEOIEywHnuFj/0DawLSKlin/6m6sMXC2NyTa3j
         9TSeZ4gqbzrEHP50qqhktyt/qx/nWl0FZyeA3AJ0RI3b0xXwwYLWLGiEdFBFUU7idNgt
         7Hb8Ew9pT9q0COM/vMe9hb2ZjPazmHDWi5oBKZ02GwjjpTgtRkDL7jtKl2DeOYclc0yA
         lgGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798180681; x=1798785481;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WfgX4tpNxNbwrCadKS4iswkw+LhkdO33SuDHweJ4J80=;
        b=Vm+D9kVUA9XO9SWBq23QJU2MIQl3oW7mV+zC8J1ZJ6Z0IeYUw7RNtbqaiwFUD3Qwat
         VQyrTBXCzCeEfbu5+XWXmWO/DFSk8283TrV6wE1B6R2VFwcvn2QoP8VJE1Ki1XHQzJOl
         Vjf71SlKbwqH2egQw9/s9wtpZ6GUxEe1t/jg+JXk4pqJrmLXcBM4zq5qtutp0wyac+Ls
         0h9xZrPYsEApsYWXCfOiMN8++UoyXX3czn3VkPh6Y7XbRqZcXrEI0zuX4ex0fdxy1LDg
         FLsJo0i7/t/cyrQBFgogznIT4Pfwx5EStvfIqH1D8X6NAe1SHY23HBcIlYvw2qUFTlWh
         rFLA==
X-Gm-Message-State: AB4q+uF/oIgji469X8hgMP8++m8M7ORfAta1Y4UXsmUiwGu005OpcFyM
	zA6mRgXxI04f+yh/sqRyqr4IGmgGesmTxIzijqECANwxgJZUBtf8wiEjFyx0
X-Gm-Gg: AZFdTZe83zBqISCVgBh0Fkjr8HiS6Cq2oB8Pt0b+PEl/raG2xnOFbKWm1BGz/5w7RoG
	HgfrKk3TttqyFAe3FKNxJn6WBs5gMFJ0Hve+rPEFS6aKGdYPi3cEyLEymodtWYEFIpMqizfn0Wt
	f8jA8Mgeo9BHIe7LxNo2WZGr0mbDsI95cLK8zbtI0W3tZw/59sxl3MOcSVD6wG44dpdwU8iKDve
	scNhcfffPz9E1NHYulRm29PlJS2hkjhUkfByo6HtAutneEvE0V5UMoQtEGqRABFthUXlteT4set
	6DSqzRhR0Dz7TtuNLCPcir8GW/9uUJ3UeO2l934sOvFduSQIAW8W8VDb8XK1z2BcaBvaxvw9QKj
	0l4pAJHByl5Q4IDEgn/Ms3vVyOO8F9igyknPtOUR/ORCtN7RnVACBnjtAYpxbET6RScFRhKF1Mo
	8WIgKkzlKJzgJcria3OUow8uGPpumfF4vUKpNrRCAUss9dA9uc9tz+4q6xvzKr+vHW3w4aapOtH
	1t7tSR6TauZ2qdalDMMFy10jECEIYNeko6n5IsFcgbMrsfaFOd2TQnGuSCtmfok13crvrUFDyDM
	CsHKzwBdInb1zyI8LQYqEe32Kdq+O0R3iOSxxuFibDPwRk/6RghTWVx44YuVJ8E=
X-Received: by 2002:a17:902:e747:b0:2f0:6b8c:deac with SMTP id d9443c01a7336-2f77210ddeamr114768845ad.4.1798180681264;
        Thu, 24 Dec 2026 22:38:01 -0800 (PST)
Received: from github.com ([20.83.206.110])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm118052015ad.28.2026.12.24.22.38.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 22:38:00 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Christopher S M Hall <christopher.s.hall@intel.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
Subject: Re: [PATCH RFC net-next 00/10] Add support for software
 timestamping using auxiliary clocks
Message-ID: <05785b06-7f95-efe6-0f70-defb37217aec@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Fri, 25 Dec 2026 06:38:00 +0000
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

Hi Christopher,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline regression:sched-bbr =
regression:sched-mem-pressure(6) regression:sched-rmem(3) =
regression:sched-rr(3) regression:sched-serverlim =E2=9A=A0=EF=B8=8F  (2 =
improvements, 129 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/51733993837

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/b4d18199382a
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1253561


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
